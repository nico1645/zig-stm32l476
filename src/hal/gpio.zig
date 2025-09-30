const std = @import("std");
const microzig = @import("microzig");
const chip = microzig.chip;
pub const peripherals = microzig.chip.peripherals;

const log = std.log.scoped(.gpio);

/// Available GPIO Ports
pub const Port = enum {
    A, B, C, D, E, F, G, H,
};

/// Pin Mode
pub const Mode = enum(u2) {
    input = 0b00,
    output = 0b01,
    alternate = 0b10,
    analog = 0b11,
};

/// Output types
pub const OutputType = enum(u1) {
    push_pull = 0,
    open_drain = 1,
};

/// Output speed
pub const Speed = enum(u2) {
    low = 0b00,
    medium = 0b01,
    high = 0b10,
    very_high = 0b11,
};

/// Pull configuration
pub const Pull = enum(u2) {
    none = 0b00,
    up = 0b01,
    down = 0b10,
};

/// Pin handles both Port + pin number
pub const Pin = struct {
    port: Port,
    n: u4,

    pub fn get_pin(port: Port, n: u4) @This() {
        return .{
            .port = port,
            .n = n
        };
    }

    fn regs(self: Pin) *volatile chip.types.peripherals.GPIO {
        return switch (self.port) {
            .A => peripherals.GPIOA,
            .B => peripherals.GPIOB,
            .C => peripherals.GPIOC,
            .D => peripherals.GPIOD,
            .E => peripherals.GPIOE,
            .F => peripherals.GPIOF,
            .G => peripherals.GPIOG,
            .H => peripherals.GPIOH,
        };
    }

    pub fn mask(self: Pin) u32 {
        return @as(u32, 1) << self.n;
    }

    // --- Configuration ---
    pub fn set_mode(self: Pin, mode: Mode) void {
        const r = self.regs();
        const pin_num: u5 = @as(u5, @intCast(self.n));
        const moder_shift: u5 = pin_num * 2;
        var val = r.MODER.raw;
        val &= ~(@as(u32, 0b11) << moder_shift);
        val |= (@as(u32, @intFromEnum(mode)) << moder_shift);
        r.MODER.raw = val;

        // Set the ASCR Analog Switch Control Reg 
        // must be set in order to work with ADC,...
        if (mode == .analog) {
            // Close analog switch for this pin so ADC sees pad voltage
            r.ASCR.raw |= (@as(u32, 1) << pin_num);
        } else {
            // open switch again
            r.ASCR.raw &= ~(@as(u32, 1) << pin_num);
        }
    }

    pub fn set_output_type(self: Pin, ot: OutputType) void {
        const r = self.regs();
        const shift: u5 = @intCast(self.n);
        var val = r.OTYPER.raw;
        val &= ~(1 << shift);
        val |= (@as(u32, @intFromEnum(ot)) << shift);
        r.OTYPER.raw = val;
    }

    pub fn set_speed(self: Pin, s: Speed) void {
        const r = self.regs();
        const shift: u5 = @as(u5, @intCast(self.n)) * 2;
        var val = r.OSPEEDR.raw;
        val &= ~(@as(u32, 0b11) << shift);
        val |= (@as(u32, @intFromEnum(s)) << shift);
        r.OSPEEDR.raw = val;
    }

    pub fn set_pull(self: Pin, p: Pull) void {
        const r = self.regs();
        const shift: u5 = @as(u5, @intCast(self.n)) * 2;
        var val = r.PUPDR.raw;
        val &= ~(@as(u32, 0b11) << shift);
        val |= (@as(u32, @intFromEnum(p)) << shift);
        r.PUPDR.raw = val;
    }

    pub fn set_alternate(self: Pin, af: u4) void {
        const r = self.regs();
        if (self.n < 8) {
            const shift: u5 = @as(u5, @intCast(self.n)) * 4;
            var v = r.AFRL.raw;
            v &= ~(@as(u32, 0b1111) << shift);
            v |= (@as(u32, af) << shift);
            r.AFRL.raw = v;
        } else {
            const shift: u5 = @as(u5, @intCast(self.n - 8)) * 4;
            var v = r.AFRH.raw;
            v &= ~(@as(u32, 0b1111) << shift);
            v |= (@as(u32, af) << shift);
            r.AFRH.raw = v;
        }
    }

    // --- I/O ---
    pub inline fn read(self: Pin) u1 {
        return if (self.regs().IDR.raw & self.mask() != 0) 1 else 0;
    }

    pub inline fn write(self: Pin, val: u1) void {
        if (val == 0)
            self.regs().BSRR.raw = @as(u32, self.mask()) << 16
        else
            self.regs().BSRR.raw = self.mask();
    }

    pub inline fn toggle(self: Pin) void {
        const r = self.regs();
        const is_set = (r.ODR.raw & self.mask()) != 0;
        self.write(@intFromBool(!is_set));
    }
};
