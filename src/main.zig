const std = @import("std");
const microzig = @import("microzig");
const hal = @import("hal.zig");
const regs = microzig.chip.peripherals;
const t = hal.gpio;

fn delay() void {
    var i: u32 = 0;
    while (i < 800_000) {
        asm volatile ("nop");
        i += 1;
    }
}

pub fn main() !void {
    // 1. Enable clock for GPIOA (bit 0 in RCC AHB2ENR)
    regs.RCC.AHB2ENR.modify(.{ .GPIOAEN = 1 });

    // LD2
    regs.GPIOA.MODER.modify(.{ .MODER5 = 0b01 });

    // 3. Blink forever
    while (true) {
        // Set PA5 high
        regs.GPIOA.ODR.modify(.{ .ODR5 = 1 });
        delay();

        // Set PA5 low
        regs.GPIOA.ODR.modify(.{ .ODR5 = 0 });
        delay();
    }
}
