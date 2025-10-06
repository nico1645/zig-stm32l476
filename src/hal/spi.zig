const std = @import("std");
const microzig = @import("microzig");
const regs = microzig.chip.peripherals;

const BitOrder = enum {
    msb_first, lsb_first
};

const MasterMode = enum {
    slave, master
};

const BaudControl = enum {
    div_2, div_4, div_8, div_16, div_32, div_64, div_128, div_256
};

const ChipSelectMode = enum {
    /// Use the SPI peripheral’s NSS pin (hardware managed)
    NSS,
    /// Ignore NSS, control chip select manually via a GPIO
    GPIO
};

const Config = struct {
    //phase: spi_f1.CPHA = .FirstEdge,
    //polarity: spi_f1.CPOL = .IdleLow,
    //master: spi_f1.MSTR = .Master, slave mode not supported yet
    //chip_select: ChipSelect = .NSS,
    master: MasterMode = .master,
    bit_order: BitOrder = .msb_first,
    baud_rate: BaudControl = .div_16, // ÷16 (CubeMX used BaudRatePrescaler=16)
    chip_select: ChipSelectMode = .GPIO
};


///TODO: 3-Wire mode, Slave mode, bidirectional mode
pub const SPI = struct {
    spi: *volatile microzig.chip.types.peripherals.SPI1,
    interface: std.io.Writer,

    pub fn apply(self: *const SPI, config: Config) void {
        self.spi.CR1.modify(.{ .SPE = 0 });

        // CR1 bits
        self.spi.CR1.modify(.{
            .MSTR = @intFromEnum(config.master),
            .BR   = @intFromEnum(config.baud_rate),
            .LSBFIRST = @intFromEnum(config.bit_order),
        });

        switch (config.chip_select) {
            .GPIO => self.spi.CR1.modify(.{
                .SSM = 1,         // software NSS
                .SSI = 1,         // keep internal NSS high
            }),
            .NSS => self.spi.CR1.modify(.{
                .SSM = 0,
                .SSI = 0,
            })
        }

        // CR2
        self.spi.CR2.modify(.{
            .DS = 0b0111,     // 8‑bit
            .FRXTH = 1,
        });

        self.spi.CR1.modify(.{ .SPE = 1 }); //Enable SPI
    }

    fn check_TX(self: *const SPI) bool {
        return self.spi.SR.read().TXE == 1;
    }

    fn check_RX(self: *const SPI) bool {
        return self.spi.SR.read().RXNE == 1;
    }

    fn busy_wait(self: *const SPI) void {
        while (self.spi.SR.read().BSY != 0) {}
    }

    pub fn stream_blocking(self: *const SPI, in: []const u8, out: []u8) void {
        std.debug.assert(in.len == out.len);
        const dr:  *volatile u8 = @ptrCast(&self.spi.DR.raw);
        while (self.check_RX()) std.mem.doNotOptimizeAway(dr.*);

        var buf_w = in;
        var buf_r = out;

        while (buf_r.len > 0) {
            while (self.check_TX() and buf_w.len > 0) {
                dr.* = buf_w[0];
                buf_w = buf_w[1..];
            }

            while (self.check_RX() and buf_r.len > 0) {
                buf_r[0] = dr.*;
                buf_r = buf_r[1..];
            }
        }
    }

    pub fn write_blocking(self: *const SPI, data: []const u8) void {
        for (data) |byte| {
            while (!self.check_TX()) {}
            const dr:  *volatile u8 = @ptrCast(&self.spi.DR.raw);
            dr.* = byte;
        }
        self.busy_wait();

        //clear flags
        std.mem.doNotOptimizeAway(self.spi.DR.read());
        std.mem.doNotOptimizeAway(self.spi.SR.read());
    }

    pub fn read_blocking(self: *const SPI, data: []u8) void {
        self.spi.DR.raw = 0;
        for (data) |*byte| {
            //send dummy byte to generate clock
            while (!(self.check_TX())) {}
            const dr:  *volatile u8 = @ptrCast(&self.spi.DR.raw);
            dr.* = 0;    // send dummy byte

            //wait for data to be received
            while (!(self.check_RX())) {}
            byte.* = dr.*;
        }
        self.busy_wait();

        std.mem.doNotOptimizeAway(self.spi.DR.read());
        std.mem.doNotOptimizeAway(self.spi.SR.read());
    }

    pub fn writer(self: *SPI) *std.Io.Writer {
        return &self.interface;
    }

    fn drainFn(w: *std.io.Writer, data: []const []const u8, splat: usize) !usize {
        const self: *SPI = @fieldParentPtr("interface", w);
        // TODO splat the number of times to print the last byte might be 0
        _ = splat;

        var written: usize = 0;

        self.write_blocking(w.buffered());
        written += w.consumeAll();

        for (data) |chunk| {
            self.write_blocking(chunk);
            written += chunk.len;
        }

        return written;
    }

    const vtable = std.io.Writer.VTable{
        .drain = drainFn,
        // flush, rebase, sendFile = defaults
    };

    pub fn init(buf: []u8) SPI {
        return .{ 
            .spi = regs.SPI2,
            .interface = .{
                .vtable = &vtable,
                .buffer = buf,
                .end = 0,
            },
        };
    }
};
