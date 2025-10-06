const std = @import("std");
const microzig = @import("microzig");
const ClockTree = @import("clocks/STM32L476R(C-E-G)Tx.zig");
const power = @import("power.zig");

pub const Config = ClockTree.Config;
pub const ConfigWithRef = ClockTree.ConfigWithRef;

const rcc = microzig.chip.peripherals.RCC;

pub const ClockInitError = error{
    HSETimeout,
    LSETimeout,
};

pub const RccPeripheral = enum {
    // --- AHB1 ---
    DMA1, DMA2, CRC, TSC,

    // --- AHB2 ---
    GPIOA, GPIOB, GPIOC, GPIOD, GPIOE, GPIOF, GPIOG, GPIOH,
    OTGFS, RNG, ADC,

    // --- AHB3 ---
    FMC, QSPI,

    // --- APB1ENR1 ---
    TIM2, TIM3, TIM4, TIM5, TIM6, TIM7,
    LCD, SPI2,
    USART2, USART3, UART4, UART5,
    I2C1, I2C2, I2C3,
    CAN1, PWR, DAC1, OPAMP, LPTIM1,

    // --- APB1ENR2 ---
    LPUART1, I2C4, SWPMI1, LPTIM2,

    // --- APB2ENR ---
    SYSCFG,
    TIM1, TIM8, TIM15, TIM16, TIM17,
    SPI1, USART1, SAI1, SAI2, DFSDM    
};

/// All the outputs are in kHz
pub const ClockOutputs = struct {
    sys: u32 = 0,         // SYSCLK
    rtc: u32 = 0,
};

const LSIConfig = struct {

};

const LSEConfig = struct {

};

const HSIConfig = struct {
};

const HSEConfig = struct {
};

const PLLConfig = struct {
};

const SysClockSelect = enum(u2) {
    msi, hsi16, hse, pll
};

const SYSClockConfig = struct {
};

const MSIClockRange = enum {
    kHz_100, kHz_200, kHz_400, kHz_800, MHz_1, 
    MHz_2, MHz_4, MHz_8, MHz_16, MHz_24, MHz_32, MHz_48,

    pub fn get_khz_clock(self: @This()) u32 {
        return switch (self) {
            .kHz_100 => 100,
            .kHz_200 => 200,
            .kHz_400 => 400,
            .kHz_800 => 800,
            .MHz_1 => 1_000,
            .MHz_2 => 2_000,
            .MHz_4 => 4_000,
            .MHz_8 => 8_000,
            .MHz_16 => 16_000,
            .MHz_24 => 24_000,
            .MHz_32 => 32_000,
            .MHz_48 => 48_000,
        };
    }
};

const MSIRangeRegister = enum(u1) {
    rcc_csr_reg, rcc_cr_reg
};

const MSIConfig = struct {
    clock_range: MSIClockRange = .MHz_4,
    range_register: MSIRangeRegister = .rcc_csr_reg,
    enabled: bool = true,
};

const Prescaler = enum(u32) {
    div_1,
    div_2,
    div_4,
    div_8,
    div_16,
    div_32,
    div_64,
    div_128,
    div_256,
    div_512,

    pub fn get_div(self: @This()) u32 {
        return switch (self) {
            .div_1 => 1,
            .div_2 => 2,
            .div_4 => 4,
            .div_8 => 8,
            .div_16 => 16,
            .div_32 => 32,
            .div_64 => 64,
            .div_128 => 128,
            .div_256 => 256,
            .div_512 => 512,
        };
    }
};


const AHBPrescaler = enum (u4) {
    div_1 = 0b0000, 
    div_2 = 0b1000, 
    div_4 = 0b1001, 
    div_8 = 0b1010, 
    div_16 = 0b1011, 
    div_64 = 0b1100, 
    div_128 = 0b1101, 
    div_256 = 0b1110, 
    div_512 = 0b1111,

    pub fn get_prescaler(self: @This()) Prescaler {
        return switch (self) {
            .div_1 => .div_1,
            .div_2 => .div_2,
            .div_4 => .div_4,
            .div_8 => .div_8,
            .div_16 => .div_16,
            .div_64 => .div_64,
            .div_128 => .div_128,
            .div_256 => .div_256,
            .div_512 => .div_512,
        };
    }
};

const ABPPrescaler = enum(u3) {
    div_1 = 0b000,
    div_2 = 0b100,
    div_4 = 0b101,
    div_8 = 0b110,
    div_16 = 0b111,

    pub fn get_prescaler(self: @This()) Prescaler {
        return switch (self) {
            .div_1 => .div_1,
            .div_2 => .div_2,
            .div_4 => .div_4,
            .div_8 => .div_8,
            .div_16 => .div_16,
        };
    }
};

const StopWakeUpClock = enum(u1) {
    msi,
    hsi16
};

const MicrocontrollerPrescaler = enum(u3) {
    div_1, div_2, div_4, div_8, div_16
};

const MicrocontrollerClockOutput = enum(u3) {
    disabled, sys_clk, msi, hsi16, hse, pll, lsi, lse
};

const ClockConfig = struct {
    sys_clock_select: SysClockSelect = .msi,
    ///Caution: Depending on device voltage software must set
    ///this bits correctly, s. t. maximum allowed frequency is not exceeded
    ahb_prescaler: AHBPrescaler = .div_1,
    abp1_prescaler: ABPPrescaler = .div_1,
    abp2_prescaler: ABPPrescaler = .div_1,
    /// System clock to use when exiting Stop mode
    stop_wake_up_clock: StopWakeUpClock = .msi,
    microcontroller_clock_output: MicrocontrollerClockOutput = .sys_clk,
    microcontrolloer_output_prescaler: MicrocontrollerPrescaler = .div_1,
    msi_config: ?MSIConfig = .{},
};

var current_clocks: ClockOutputs = validate_clocks(.{});

pub fn get_system_clock_src() SysClockSelect {
    return @enumFromInt(rcc.CFGR.read().SWS);
}

fn get_effective_clock_rate(base_clock_khz: u32, prescaler: Prescaler) u32 {
    return base_clock_khz >> (prescaler + 1);
}

/// Main entry point
pub fn setup_clock(comptime cfg: ClockConfig) ClockInitError!void {
    const clks = comptime validate_clocks(cfg);

    // Flash latency
    set_flash(clks.sys);

    // Ensure safe defaults
    secure_enable();

    // Oscillators
    //if (cfg.HSICalibrationValue) |v| config_hsi(v);
    if (cfg.msi_config) |msi_config| config_msi(msi_config);
    //try config_hse(cfg);
    //try config_lse(cfg);

    // PLL
    //try config_pll(cfg);

    // Prescalers + peripheral mux
    //config_prescalers(cfg);
    //config_peripherals(cfg);

    // Sysclk switch
    //try config_system_clock(cfg);

    // RTC
    //config_rtc(cfg);

    current_clocks = clks;
}

fn validate_clocks(comptime cfg: ClockConfig) ClockOutputs {
    return .{
        .sys = switch (cfg.sys_clock_select) {
                   .msi => (cfg.msi_config orelse .{}).clock_range.get_khz_clock(),
                   else => @panic("not implemented")
               },
        .rtc = 0
    };
}

fn set_flash(sysclk: u32) void {
    // adjust latency according to STM32L4 datasheet (Vcore range 1)
    const flash = microzig.chip.peripherals.FLASH;
    if (sysclk <= 16_000_000) { flash.ACR.modify(.{ .LATENCY = 0 }); }
    else if (sysclk <= 32_000_000) { flash.ACR.modify(.{ .LATENCY = 1 }); }
    else if (sysclk <= 48_000_000) { flash.ACR.modify(.{ .LATENCY = 2 }); }
    else if (sysclk <= 64_000_000) { flash.ACR.modify(.{ .LATENCY = 3 }); }
    else flash.ACR.modify(.{ .LATENCY = 4 });
}

fn secure_enable() void {
    // Ensure MSI on
    rcc.CR.modify(.{ .MSION = 1 });
    while (rcc.CR.read().MSIRDY == 0) {
        asm volatile ("" ::: .{ .memory = true });
    }
    // reset to MSI as SYSCLK
    rcc.CFGR.modify(.{ .SW = 0 });
    while (rcc.CFGR.read().SWS != 0) {
        asm volatile ("" ::: .{ .memory = true });
    }
    // Turn off PLL, HSE, LSE first
    rcc.CR.modify(.{
        .PLLON = 0,
        .HSEON = 0,
        .HSION = 0,
    });
}

fn config_hsi(value: u32) void {
    rcc.CR.modify(.{ .HSION = 1 });
    while (rcc.CR.read().HSIRDY == 0) {
        asm volatile ("" ::: .{ .memory = true });
    }
    rcc.ICSCR.modify(.{ .HSITRIM = @truncate(value) });
}

fn config_msi(cfg: MSIConfig) void {
    rcc.CR.modify(.{ .MSIRGSEL = @intFromEnum(cfg.range_register) });
    if (cfg.enabled) {
        rcc.CR.modify(.{ .MSION = 1 });
        while (rcc.CR.read().MSIRDY == 0) {
            asm volatile ("" ::: .{ .memory = true });
        }
    } else {
        rcc.CR.modify(.{ .MSION = 0 });
    }
    if (cfg.range_register == .rcc_cr_reg) {
        rcc.CR.modify(.{ .MSIRANGE = @intFromEnum(cfg.clock_range) });
    } else {
        rcc.CSR.modify(.{ .MSISRANGE = @intFromEnum(cfg.clock_range) });
    }
}

fn config_hse(cfg: ClockTree.Config) ClockInitError!void {
    if (cfg.HSEOSC) |_| {
        rcc.CR.modify(.{ .HSEON = 1 });
        var timeout: usize = 0;
        while (rcc.CR.read().HSERDY == 0) : (timeout += 1) {
            if (timeout > 10_000_000) return error.HSETimeout;
        }
    }
}

fn config_lse(cfg: ClockTree.Config) ClockInitError!void {
    if (cfg.LSEOSC) |_| {
        // backup domain access
        power.backup_domain_protection(false);
        rcc.BDCR.modify(.{ .LSEDRV = 2 });
        rcc.BDCR.modify(.{ .LSEON = 1 });
        var timeout: usize = 0;
        while (rcc.BDCR.read().LSERDY == 0) : (timeout += 1) {
            if (timeout > 10_000_000) return error.LSETimeout;
        }
    }
}

fn config_pll(cfg: ClockTree.Config) ClockInitError!void {
    rcc.CR.modify(.{ .PLLON = 0 });
    while (rcc.CR.read().PLLRDY != 0) {
        asm volatile ("" ::: .{ .memory = true });
    }

    var cfgr = rcc.PLLCFGR.read();
    if (cfg.PLLSource) |s| cfgr.PLLSRC = @intFromEnum(s);
    if (cfg.PLLM) |m| cfgr.PLLM = @as(u3, @intFromFloat(m.get())) - 1;
    if (cfg.PLLN) |n| cfgr.PLLN = @as(u7, @intFromFloat(n.get()));
    if (cfg.PLLP) |p| cfgr.PLLP = switch (p) { .RCC_PLLP_DIV7 => 0, .RCC_PLLP_DIV17 => 1 };
    //if (cfg.PLLQ) |q| cfgr.PLLQ = (q.get() >> 1) - 1;
    //if (cfg.PLLR) |r| cfgr.PLLR = (r.get() >> 1) - 1;
    rcc.PLLCFGR.write(cfgr);

    rcc.CR.modify(.{ .PLLON = 1 });
    while (rcc.CR.read().PLLRDY == 0) {
        asm volatile ("" ::: .{ .memory = true });
    }
}

fn config_prescalers(cfg: ClockConfig) void {
    var cfgr = rcc.CFGR.read();
    cfgr.HPRE = @intFromEnum(cfg.ahb_prescaler);
    cfgr.PPRE1 = @intFromEnum(cfg.abp1_prescaler);
    cfgr.PPRE2 = @intFromEnum(cfg.abp2_prescaler);
    rcc.CFGR.write(cfgr);
}

fn config_peripherals(cfg: ClockTree.Config) void {
    var ccipr = rcc.CCIPR.read();
    if (cfg.USART1Mult) |sel| ccipr.USART1SEL = @as(u2, @intCast(sel.get()));
    if (cfg.USART2Mult) |sel| ccipr.USART2SEL = @as(u2, @intCast(sel.get()));
    if (cfg.USART3Mult) |sel| ccipr.USART3SEL = @as(u2, @intCast(sel.get()));
    if (cfg.LPUART1Mult) |sel| ccipr.LPUART1SEL = @as(u2, @intCast(sel.get()));
    if (cfg.I2C1Mult) |sel| ccipr.I2C1SEL = @as(u2, @intCast(sel.get()));
    if (cfg.I2C2Mult) |sel| ccipr.I2C2SEL = @as(u2, @intCast(sel.get()));
    if (cfg.I2C3Mult) |sel| ccipr.I2C3SEL = @as(u2, @intCast(sel.get()));
    if (cfg.LPTIM1Mult) |sel| ccipr.LPTIM1SEL = @as(u2, @intCast(sel.get()));
    if (cfg.LPTIM2Mult) |sel| ccipr.LPTIM2SEL = @as(u2, @intCast(sel.get()));
    if (cfg.SAI1Mult) |sel| ccipr.SAI1SEL = @as(u2, @intCast(sel.get()));
    if (cfg.SAI2Mult) |sel| ccipr.SAI2SEL = @as(u2, @intCast(sel.get()));
    if (cfg.CK48Mult) |sel| ccipr.CLK48SEL = @as(u2, @intCast(sel.get()));
    if (cfg.ADCMult) |sel| ccipr.ADCSEL = @as(u2, @intCast(sel.get()));
    rcc.CCIPR.write(ccipr);
}

fn config_system_clock(cfg: ClockConfig) ClockInitError!void {
    rcc.CFGR.modify(.{ 
        .SW = @intFromEnum(cfg.sys_clock_select),
        .STOPWUCK = @intFromEnum(cfg.stop_wake_up_clock),
        .MCOSEL = @intFromEnum(cfg.microcontroller_clock_output),
        .MCOPRE = @intFromEnum(cfg.microcontrolloer_output_prescaler)
    });
    while (rcc.CFGR.read().SWS != @intFromEnum(cfg.sys_clock_select)) {
        asm volatile ("" ::: .{ .memory = true });
    }
}

fn config_rtc(cfg: ClockTree.Config) ClockInitError!void {
    if (cfg.RTCClkSource) |sel| {
        power.backup_domain_protection(false);
        rcc.BDCR.modify(.{ .RTCSEL = @as(u2, @intCast(sel.get())) });
        power.backup_domain_protection(true);
    }
}

fn set_clock(p: RccPeripheral, val: u1) void {
    switch (p) {
        // AHB1
        .DMA1 => rcc.AHB1ENR.modify(.{ .DMA1EN = val }),
        .DMA2 => rcc.AHB1ENR.modify(.{ .DMA2EN = val }),
        .CRC  => rcc.AHB1ENR.modify(.{ .CRCEN = val }),
        .TSC  => rcc.AHB1ENR.modify(.{ .TSCEN = val }),

        // AHB2
        .GPIOA => rcc.AHB2ENR.modify(.{ .GPIOAEN = val }),
        .GPIOB => rcc.AHB2ENR.modify(.{ .GPIOBEN = val }),
        .GPIOC => rcc.AHB2ENR.modify(.{ .GPIOCEN = val }),
        .GPIOD => rcc.AHB2ENR.modify(.{ .GPIODEN = val }),
        .GPIOE => rcc.AHB2ENR.modify(.{ .GPIOEEN = val }),
        .GPIOF => rcc.AHB2ENR.modify(.{ .GPIOFEN = val }),
        .GPIOG => rcc.AHB2ENR.modify(.{ .GPIOGEN = val }),
        .GPIOH => rcc.AHB2ENR.modify(.{ .GPIOHEN = val }),
        .OTGFS => rcc.AHB2ENR.modify(.{ .OTGFSEN = val }),
        .RNG   => rcc.AHB2ENR.modify(.{ .RNGEN = val }),
        .ADC   => rcc.AHB2ENR.modify(.{ .ADCEN = val }),

        // AHB3
        .FMC  => rcc.AHB3ENR.modify(.{ .FMCEN = val }),
        .QSPI => rcc.AHB3ENR.modify(.{ .QSPIEN = val }),

        // APB1 ENR1
        .TIM2 => rcc.APB1ENR1.modify(.{ .TIM2EN = val }),
        .TIM3 => rcc.APB1ENR1.modify(.{ .TIM3EN = val }),
        .TIM4 => rcc.APB1ENR1.modify(.{ .TIM4EN = val }),
        .TIM5 => rcc.APB1ENR1.modify(.{ .TIM5EN = val }),
        .TIM6 => rcc.APB1ENR1.modify(.{ .TIM6EN = val }),
        .TIM7 => rcc.APB1ENR1.modify(.{ .TIM7EN = val }),
        .LCD  => rcc.APB1ENR1.modify(.{ .LCDEN = val }),
        .SPI2 => rcc.APB1ENR1.modify(.{ .SPI2EN = val }),
        .USART2 => rcc.APB1ENR1.modify(.{ .USART2EN = val }),
        .USART3 => rcc.APB1ENR1.modify(.{ .USART3EN = val }),
        .UART4  => rcc.APB1ENR1.modify(.{ .UART4EN = val }),
        .UART5  => rcc.APB1ENR1.modify(.{ .UART5EN = val }),
        .I2C1 => rcc.APB1ENR1.modify(.{ .I2C1EN = val }),
        .I2C2 => rcc.APB1ENR1.modify(.{ .I2C2EN = val }),
        .I2C3 => rcc.APB1ENR1.modify(.{ .I2C3EN = val }),
        .CAN1 => rcc.APB1ENR1.modify(.{ .CAN1EN = val }),
        .PWR  => rcc.APB1ENR1.modify(.{ .PWREN = val }),
        .DAC1 => rcc.APB1ENR1.modify(.{ .DAC1EN = val }),
        .OPAMP => rcc.APB1ENR1.modify(.{ .OPAMPEN = val }),
        .LPTIM1 => rcc.APB1ENR1.modify(.{ .LPTIM1EN = val }),

        // APB1 ENR2
        .LPUART1 => rcc.APB1ENR2.modify(.{ .LPUART1EN = val }),
        .I2C4    => rcc.APB1ENR2.modify(.{ .I2C4EN = val }),
        .SWPMI1  => rcc.APB1ENR2.modify(.{ .SWPMI1EN = val }),
        .LPTIM2  => rcc.APB1ENR2.modify(.{ .LPTIM2EN = val }),

        // APB2
        .SYSCFG  => rcc.APB2ENR.modify(.{ .SYSCFGEN = val }),
        .TIM1    => rcc.APB2ENR.modify(.{ .TIM1EN = val }),
        .TIM8    => rcc.APB2ENR.modify(.{ .TIM8EN = val }),
        .TIM15   => rcc.APB2ENR.modify(.{ .TIM15EN = val }),
        .TIM16   => rcc.APB2ENR.modify(.{ .TIM16EN = val }),
        .TIM17   => rcc.APB2ENR.modify(.{ .TIM17EN = val }),
        .SPI1    => rcc.APB2ENR.modify(.{ .SPI1EN = val }),
        .USART1  => rcc.APB2ENR.modify(.{ .USART1EN = val }),
        .SAI1    => rcc.APB2ENR.modify(.{ .SAI1EN = val }),
        .SAI2    => rcc.APB2ENR.modify(.{ .SAI2EN = val }),
        .DFSDM    => rcc.APB2ENR.modify(.{ .DFSDMEN = val }),
    }
}

pub fn enable_clock(p: RccPeripheral) void {
    set_clock(p, 1);
}

pub fn disable_clock(p: RccPeripheral) void {
    set_clock(p, 0);
}

/// Access to computed frequencies:
pub fn get_current_clocks() ClockOutputs { return current_clocks; }
