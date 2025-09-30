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

pub const ClockOutputs = struct {
    SYS: u32 = 0,         // SYSCLK
    USART2: u32 = 0,
    RTC: u32 = 0,
};

var current_clocks: ClockOutputs = validate_clocks(.{});

/// Main entry point
pub fn apply_clock(comptime cfg: ClockTree.Config) ClockInitError!void {
    const clks = comptime validate_clocks(cfg);

    // Flash latency
    set_flash(clks.SYS);

    // Ensure safe defaults
    secure_enable();

    // Oscillators
    if (cfg.HSICalibrationValue) |v| config_hsi(v);
    if (cfg.MSIRC) |_| config_msi(cfg);
    try config_hse(cfg);
    try config_lse(cfg);

    // PLL
    try config_pll(cfg);

    // Prescalers + peripheral mux
    config_prescalers(cfg);
    config_peripherals(cfg);

    // Sysclk switch
    try config_system_clock(cfg);

    // RTC
    try config_rtc(cfg);

    current_clocks = clks;
}

fn validate_clocks(comptime cfg: ClockTree.Config) ClockOutputs {
    const t = ClockTree.ClockTree.init_comptime(cfg);
    return .{
        .SYS = @intFromFloat(t.SysCLKOutput.get_comptime()),
        .USART2 = @intFromFloat(t.USART2output.get_comptime()),
        .RTC = @intFromFloat(t.RTCOutput.get_comptime())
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

fn config_msi(cfg: ClockTree.Config) void {
    rcc.CR.modify(.{ .MSION = 1 });
    while (rcc.CR.read().MSIRDY == 0) {
        asm volatile ("" ::: .{ .memory = true });
    }
    if (cfg.MSIRC) |range| {
        rcc.CR.modify(.{ .MSIRANGE = @intFromEnum(range) });
    }
    if (cfg.MSIAutoCalibration == .ENABLED) {
        rcc.CR.modify(.{ .MSIPLLEN = 1 });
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

fn config_prescalers(cfg: ClockTree.Config) void {
    var cfgr = rcc.CFGR.read();
    if (cfg.AHBPrescaler) |h| cfgr.HPRE = @intFromEnum(h);
    if (cfg.APB1Prescaler) |p| cfgr.PPRE1 = @intFromEnum(p);
    if (cfg.APB2Prescaler) |p| cfgr.PPRE2 = @intFromEnum(p);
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

fn config_system_clock(cfg: ClockTree.Config) ClockInitError!void {
    if (cfg.SysClkSource) |src| {
        rcc.CFGR.modify(.{ .SW = @intFromEnum(src) });
        while (rcc.CFGR.read().SWS != @intFromEnum(src)) {
            asm volatile ("" ::: .{ .memory = true });
        }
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
