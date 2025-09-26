const std = @import("std");
const microzig = @import("microzig");

const pwr = microzig.chip.peripherals.PWR;

pub const PvdThreshold = enum(u3) {
    V2_0,
    V2_2,
    V2_4,
    V2_5,
    V2_6,
    V2_8,
    V2_9,
    Ext
};

pub const DeepsleepModes = enum(u3) {
    stop0,
    stop1,
    stop2,
    standby,
    shutdown
};

pub const VoltRegulatorMode = enum(u2) {
    range1 = 0b01,
    range2 = 0b10
};

pub const PowerConfig = struct {
    pvd_threshold: PvdThreshold = .V2_9,
    deepsleep_mode: DeepsleepModes = .stop0, //define the deepsleep behavior
    volt_scaling_range: VoltRegulatorMode = .range1,
    low_power_mode: bool = false, //enable/disable the low power mode
};

pub inline fn apply(config: PowerConfig) void {
    pwr.CR1.modify(.{
        .LPMS = @intFromEnum(config.deepsleep_mode),
        .VOS = @intFromEnum(config.volt_scaling_range),
        .LPR = @intFromBool(config.low_power_mode)
    });

    pwr.CR2.modify(.{
        .PLS = @intFromEnum(config.pvd_threshold)
    });
}

///enable/disable the power voltage detection peripheral.
pub inline fn set_pvd(set: bool) void {
    pwr.CR2.modify(.{ .PVDE = @intFromBool(set) });
}

///get the current power detection status.
///0 = VDD/VDDA is higher than the threshold.
///1 = VDD/VDDA is lower than the threshold.
pub inline fn pvd_status() u1 {
    return pwr.SR2.read().PVDO;
}

///enable/disable the backup domain write protection.
///this is used to protect the RTC and backup registers.
pub inline fn backup_domain_protection(set: bool) void {
    pwr.CR1.modify(.{ .DBP = @intFromBool(!set) });
}
