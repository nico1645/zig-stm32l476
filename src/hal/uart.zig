const std = @import("std");
const microzig = @import("microzig");

const regs = microzig.chip.peripherals;

pub const UartWriter = struct {
    interface: std.io.Writer,

    uart: *volatile microzig.chip.types.peripherals.USART2,

    clock_hz: u32,

    baud: u32,

    pub fn init(buf: []u8, clock_hz: u32, baud: u32) UartWriter {
        var self = UartWriter{
            .interface = .{
                .vtable = &vtable,
                .buffer = buf,
                .end = 0,
            },
            .uart = regs.USART2,
            .clock_hz = clock_hz,
            .baud = baud,
        };
        self.setup_hw();
        return self;
    }

    pub fn writer(self: *UartWriter) *std.io.Writer {
        return &self.interface;
    }

    fn setup_hw(self: *UartWriter) void {
        // Configure PA2=TX, PA3=RX as AF7
        regs.GPIOA.MODER.modify(.{ .MODER2 = 0b10, .MODER3 = 0b10 });
        regs.GPIOA.AFRL.modify(.{ .AFRL2 = 7, .AFRL3 = 7 });

        // Set BRR for baud = fck / baud
        const brr_val: u32 = @divTrunc(self.clock_hz, self.baud);
        self.uart.BRR.write_raw(brr_val);

        // Enable UE, TE, RE
        self.uart.CR1.modify(.{ .UE = 1, .TE = 1, .RE = 1 });
    }

    fn write_byte(self: *UartWriter, b: u8) void {
        // Wait until TXE flag
        while (self.uart.ISR.read().TXE == 0) {}
        self.uart.TDR.write_raw(b);
    }

    /// std.io.Writer.VTable.drain implementation
    fn drainFn(w: *std.io.Writer, data: []const []const u8, splat: usize) !usize {
        const self: *UartWriter = @fieldParentPtr("interface", w);
        // splat the number of times to print the last byte might be 0
        _ = splat;

        var written: usize = 0;

        for (w.buffered()) |b| {
            self.write_byte(b);
            written += 1;
        }
        _ = w.consumeAll();

        for (data) |chunk| {
            for (chunk) |b| {
                self.write_byte(b);
                written += 1;
            }
        }

        return written;
    }

    const vtable = std.io.Writer.VTable{
        .drain = drainFn,
        // flush, rebase, sendFile = defaults
    };
};

var uart_logger: ?*std.Io.Writer = null;

///Set a specific uart instance to be used for logging.
///
///Allows system logging over uart via:
///pub const microzig_options = .{
///    .logFn = hal.uart.log,
///};
pub fn init_logger(uart: *UartWriter) void {
    uart_logger = uart.writer();
    if (uart_logger) |logger| {
        logger.writeAll("\r\n================ STARTING NEW LOGGER ================\r\n") catch {};
    }
}

///Disables logging via the uart instance.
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
