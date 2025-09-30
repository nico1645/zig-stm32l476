const std = @import("std");
const microzig = @import("microzig");
const chip = microzig.chip;
const regs = chip.peripherals;
const rcc = @import("rcc.zig");
const timer = @import("timer.zig");

pub const SampleRate = enum(u3) {
    rate_1, rate_2, rate_3, rate_4, rate_5, rate_6, rate_7
};
pub const Alignment = enum(u1) {
    right = 0,
    left = 1,
};

pub const ReadError = error{
    InvalidChannel,
    ADCNotEnabled,
};

pub var ADVREGEN_STAB_TIME: u32 = 30; 

///1ms, this is the time to stabilize Vrefint and temperature sensor
pub var STAB_VREFE_TIME: u32 = 1000;

const ADCConfig = struct {
};


pub const ADC = struct {
    regs: *volatile chip.types.peripherals.ADC1,

    pub fn enable(self: *const ADC, config: ADCConfig) void {
        _ = config;
        const adc = self.regs;
        rcc.enable_clock(.ADC);
        if (!timer.tim2_enabled()) {
            timer.tim2_init();
        }

        // Set MSI clock source for ADC
        regs.RCC.CCIPR.modify(.{ .ADCSEL = 0b11 });

        // Exit deep power-down + regulator on
        adc.CR.modify(.{ .DEEPPWD = 0 });
        adc.CR.modify(.{ .ADVREGEN = 1 });
        timer.sleep_micros_busy(ADVREGEN_STAB_TIME);

        // Ensure ADC disabled
        if (adc.CR.read().ADEN == 1) {
            adc.CR.modify(.{ .ADDIS = 1 });
            while (adc.CR.read().ADEN == 1) {}
        }

        // Clearing ADC Flags
        adc.ISR.raw = 0xFFFF_FFFF;

        // Default settings
        regs.ADC_Common.CCR.modify(.{
            .CKMODE = 0b00,           // async mode
            .PRESC = 0b0011,  // divide async kernel clock by 6
        });

        // Calibrate while ADC disabled
        adc.CR.modify(.{ .ADCALDIF = 0 });
        adc.CR.modify(.{ .ADCAL = 1 });
        while (adc.CR.read().ADCAL == 1) {
            asm volatile ("" ::: .{ .memory = true });
        }
        timer.sleep_micros_busy(5);

        // Default configuration options
        adc.CFGR.modify(.{
            .RES = 0b00,     // 12-bit
            .ALIGN = 0,      // right
            .CONT = 0,       // continuous
            .EXTEN = 0,      // software trigger
            .OVRMOD = 1,     // overwrite (like HAL ADC_OVR_DATA_OVERWRITTEN)
            .DMAEN = 0,
            .DMACFG = 0,
        });

        // Clear ADRDY and enable ADC
        adc.ISR.modify(.{ .ADRDY = 1 });
        adc.CR.modify(.{ .ADEN = 1 });

        while (adc.ISR.read().ADRDY == 0) {
            asm volatile ("" ::: .{ .memory = true });
        }
    }

    pub fn disable(self: *const ADC) void {
        const adc = self.regs;
        adc.CR2.raw = 0; //force reset
    }

    pub fn set_channel_sample_rate(self: *const ADC, channel: u5, sample_rate: SampleRate) void {
        if (channel > 18) return; //invalid channel, do nothing
        const adc = self.regs;
        const smpr_index = if (channel < 10) channel else channel - 10;
        const rate: u32 = @intFromEnum(sample_rate);
        const smpr_val = rate << (smpr_index * 3);

        if (channel < 10) {
            adc.SMPR1.raw |= smpr_val;
        } else {
            adc.SMPR2.raw |= smpr_val;
        }
    }

    pub fn set_multiple_channels_sample_rate(self: *const ADC, sample_rates: []const SampleRate) void {
        const len = @min(sample_rates.len, 18);
        for (0..len, sample_rates) |i, rate| {
            self.set_channel_sample_rate(@intCast(i), rate);
        }
    }

    /// Read a single channel and returns the value.
    ///
    /// NOTE: this is a blocking call, it will wait for the conversion to finish.
    pub fn read_single_channel(self: *const ADC, channel: u5) ReadError!u16 {
        if (channel > 18) return ReadError.InvalidChannel;
        const adc = self.regs;
        const cr = regs.ADC1.CR.read();
        if (cr.ADEN == 0) return ReadError.ADCNotEnabled;

        adc.SQR1.modify(.{ .L = 0, .SQ1 = channel });
        adc.CR.modify(.{ .ADSTART = 1 });

        //wait for conversion to finish
        while (adc.ISR.read().EOC == 0) {
            asm volatile ("" ::: .{ .memory = true });
        }
        const result: u16 = adc.DR.read().RDATA;

        return result;
    }

    ///load a sequence of channels to be converted by `read_multiple_channels` function.
    /// the read sequence is determined by the order of the channels in the sequence array.
    /// only the first 16 sequence elements are used, the rest are ignored.
    //pub fn load_sequence(self: *const ADC, sequence: []const u5) void {
    //    const adc = self.regs;
    //    const len = @min(17, sequence.len);
    //    const to_load = sequence[0..len];
    //    for (to_load, 0..len) |sq, index| {
    //        const bit_index: u5 = @intCast((index % 6) * 5); //each channel takes 5 bits
    //        const mask = @as(u32, sq) << bit_index;
    //        if (index < 6) {
    //            adc.SQR3.raw |= mask; //load into SQR3
    //        } else if (index < 12) {
    //            adc.SQR2.raw |= mask; //load into SQR2
    //        } else {
    //            adc.SQR1.raw |= mask; //load into SQR1
    //        }
    //    }
    //    adc.SQR1.modify(.{ .L = @as(u4, @intCast(len - 1)) }); //set number of conversions
    //}

    ///// Read multiple channels and returns the values in the order they were loaded in `load_sequence`.
    /////
    ///// NOTE: this is a blocking call, it will wait for All conversion to finish.
    //pub fn read_multiple_channels(self: *const ADC, recv: []u16) ReadError![]const u16 {
    //    const adc = self.regs;
    //    const cr2 = adc.CR2.read();
    //    if (cr2.ADON == 0) return ReadError.ADCNotEnabled;
    //    const seq_len = adc.SQR1.read().L + 1; //get the number of conversions
    //    const len = @min(recv.len, seq_len);
    //    const to_read = recv[0..len];

    //    adc.SR.raw = 0; //clear all status flag

    //    adc.CR1.modify(.{
    //        .DISCEN = 1,
    //        .DISCNUM = 0,
    //    }); //discontinuous mode

    //    adc.CR2.modify(.{ .SWSTART = 1 }); //start conversion, if software trigger is not enabled, this will do nothing

    //    for (to_read) |*data| {
    //        while (adc.SR.read().EOC == 0) {
    //            asm volatile ("nop");
    //        }
    //        data.* = adc.DR.read().DATA; //read the data register, this will also clear the EOC flag
    //        adc.CR2.modify(.{ .SWSTART = 1 }); //start conversion, if software trigger is not enabled, this will do nothing

    //    }
    //    adc.SR.raw = 0; //clear all status flag

    //    adc.CR1.modify(.{
    //        .DISCEN = 0,
    //    }); //disable scan mode

    //    return to_read;
    //}

    pub fn init() ADC {
        return .{
            .regs = regs.ADC1,
        };
    }
};
