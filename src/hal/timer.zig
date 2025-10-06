const std = @import("std");
const microzig = @import("microzig");
const regs = microzig.chip.peripherals;
const rcc = @import("rcc.zig");

/// Careful if sys clock is less than 1MHz timer is incorrect
pub fn tim2_init() void {
    rcc.enable_clock(.TIM2);
    const clock_rate_MHz = rcc.get_current_clocks().sys / 1000;
    std.debug.assert(clock_rate_MHz > 0);

    // 4 MHz / (3+1) = 1 MHz
    regs.TIM2.PSC.modify(.{.PSC = @as(u16, @intCast(clock_rate_MHz - 1))});
    regs.TIM2.ARR.write_raw(0xFFFF_FFFF);   // full 32-bit range
    regs.TIM2.CNT.write_raw(@as(u32, 0));

    regs.TIM2.EGR.modify(.{ .UG = 1});

    regs.TIM2.CR1.modify(.{ .CEN = 1 });
}

pub fn tim2_enabled() bool {
    return regs.TIM2.CR1.read().CEN == 1;
}

pub fn micros() u32 {
    return @intCast(regs.TIM2.CNT.raw);
}

pub fn millis() u32 {
    return micros() / 1000;
}

pub fn sleep_micros_busy(delay: u32) void {
    const start = micros();
    while (micros() - start < delay) {
        asm volatile ("" ::: .{ .memory = true });
    }
}

pub fn sleep_millis_busy(delay: u32) void {
    sleep_micros_busy(delay * 1000);
}

pub fn timer_start() u32 {
    return micros();
}

pub fn timer_expired(start: u32, delay_micros: u32) bool {
    return (micros() - start) >= delay_micros;
}

