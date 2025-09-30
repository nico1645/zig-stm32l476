const std = @import("std");
const microzig = @import("microzig");

const regs = microzig.chip.peripherals;

pub const Uart = struct {
    writer_interface: std.io.Writer,
    reader_interface: std.Io.Reader,

    uart: *volatile microzig.chip.types.peripherals.USART2,

    clock_hz: u32,

    baud: u32,

    pub fn init(write_buf: []u8, read_buf: []u8, clock_hz: u32, baud: u32) Uart {
        var self = Uart{
            .writer_interface = .{
                .vtable = &writer_vtable,
                .buffer = write_buf,
                .end = 0,
            },
            .reader_interface = .{
                .vtable = &reader_vtable,
                .buffer = read_buf,
                .end = 0,
                .seek = 0,
            },
            .uart = regs.USART2,
            .clock_hz = clock_hz,
            .baud = baud,
        };
        self.setup_hw();
        return self;
    }

    pub fn writer(self: *@This()) *std.io.Writer {
        return &self.writer_interface;
    }

    pub fn reader(self: *@This()) *std.io.Reader {
        return &self.reader_interface;
    }

    fn setup_hw(self: *@This()) void {
        // Configure PA2=TX, PA3=RX as AF7
        regs.GPIOA.MODER.modify(.{ .MODER2 = 0b10, .MODER3 = 0b10 });
        regs.GPIOA.AFRL.modify(.{ .AFRL2 = 7, .AFRL3 = 7 });

        // Set BRR for baud = fck / baud
        std.debug.assert(self.baud != 0);
        const brr_val: u32 = @divTrunc(self.clock_hz, self.baud);
        self.uart.BRR.write_raw(brr_val);

        // Enable UE, TE, RE
        self.uart.CR1.modify(.{ .UE = 1, .TE = 1, .RE = 1 });
    }

    fn write_byte(self: *@This(), b: u8) void {
        // Wait until TXE flag
        while (self.uart.ISR.read().TXE == 0) {}
        self.uart.TDR.write_raw(b);
    }

    fn read_byte(self: *@This()) u8 {
        while (self.uart.ISR.read().RXNE == 0) {}
        return @intCast(self.uart.RDR.read().RDR & 0xFF);
    }

    fn streamFn(r: *std.Io.Reader, w: *std.Io.Writer, limit: std.Io.Limit) std.Io.Reader.StreamError!usize {
        if (limit == .nothing) {
            return 0;
        }
        const self: *Uart = @fieldParentPtr("reader_interface", r);

        const b = read_byte(self);
        try w.writeByte(b);
        return 1;
    }

    fn drainFn(w: *std.Io.Writer, data: []const []const u8, splat: usize) !usize {
        const self: *Uart = @fieldParentPtr("writer_interface", w);
        // splat the number of times to print the last byte might be 0
        _ = splat;

        var written: usize = 0;

        for (w.buffered()) |b| {
            self.write_byte(b);
        }
        written += w.consumeAll();

        for (data) |chunk| {
            for (chunk) |b| {
                self.write_byte(b);
                written += 1;
            }
        }

        return written;
    }

    const writer_vtable = std.io.Writer.VTable{
        .drain = drainFn,
    };

    const reader_vtable = std.io.Reader.VTable{
        .stream = streamFn
    };
};

var uart_logger: ?*std.Io.Writer = null;

///Set a specific uart instance to be used for logging.
///
///Allows system logging over uart via:
///pub const microzig_options = .{
///    .logFn = hal.uart.log,
///};
pub fn init_logger(writer: *std.Io.Writer) void {
    uart_logger = writer;
    if (uart_logger) |logger| {
        logger.writeAll("\r\n================ STARTING NEW LOGGER ================\r\n") catch {};
    }
}

pub fn deinit_logger() void {
    uart_logger = null;
}

pub fn log(comptime level: std.log.Level, comptime scope: @TypeOf(.EnumLiteral), comptime format: []const u8, args: anytype) void {
    const prefix = comptime level.asText() ++ switch (scope) {
        .default => ": ",
        else => " (" ++ @tagName(scope) ++ "): ",
    };

    if (uart_logger) |uart| {
        uart.print(prefix ++ format ++ "\r\n", args) catch {};
    }
}
