//! STM32L476
const microzig = @import("microzig");
const mmio = @import("microzig").mmio;
pub const types = @import("types.zig");

pub const Interrupt = struct {
    name: [:0]const u8,
    index: i16,
    description: ?[:0]const u8,
};

pub const properties = struct {
    pub const @"cpu.endian" = "little";
    pub const @"cpu.fpuPresent" = "true";
    pub const @"cpu.mpuPresent" = "true";
    pub const @"cpu.name" = "CM4";
    pub const @"cpu.nvicPrioBits" = "4";
    pub const @"cpu.revision" = "r0p1";
    pub const @"cpu.vendorSystickConfig" = "false";
};

pub const interrupts: []const Interrupt = &.{
    .{ .name = "NMI", .index = -14, .description = null },
    .{ .name = "HardFault", .index = -13, .description = null },
    .{ .name = "MemManageFault", .index = -12, .description = null },
    .{ .name = "BusFault", .index = -11, .description = null },
    .{ .name = "UsageFault", .index = -10, .description = null },
    .{ .name = "SVCall", .index = -5, .description = null },
    .{ .name = "PendSV", .index = -2, .description = null },
    .{ .name = "SysTick", .index = -1, .description = null },
    .{ .name = "WWDG", .index = 0, .description = "Window Watchdog interrupt" },
    .{ .name = "PVD_PVM", .index = 1, .description = "PVD through EXTI line detection" },
    .{ .name = "TAMP_STAMP", .index = 2, .description = "Tamper and TimeStamp interrupts" },
    .{ .name = "RTC_WKUP", .index = 3, .description = 
    \\RTC Tamper or TimeStamp /CSS on LSE through
    \\        EXTI line 19 interrupts
    },
    .{ .name = "FLASH", .index = 4, .description = "Flash global interrupt" },
    .{ .name = "RCC", .index = 5, .description = "RCC global interrupt" },
    .{ .name = "EXTI0", .index = 6, .description = "EXTI Line 0 interrupt" },
    .{ .name = "EXTI1", .index = 7, .description = "EXTI Line 1 interrupt" },
    .{ .name = "EXTI2", .index = 8, .description = "EXTI Line 2 interrupt" },
    .{ .name = "EXTI3", .index = 9, .description = "EXTI Line 3 interrupt" },
    .{ .name = "EXTI4", .index = 10, .description = "EXTI Line 4 interrupt" },
    .{ .name = "DMA1_CH1", .index = 11, .description = "DMA1 Channel1 global interrupt" },
    .{ .name = "DMA1_CH2", .index = 12, .description = "DMA1 Channel2 global interrupt" },
    .{ .name = "DMA1_CH3", .index = 13, .description = "DMA1 Channel3 interrupt" },
    .{ .name = "DMA1_CH4", .index = 14, .description = "DMA1 Channel4 interrupt" },
    .{ .name = "DMA1_CH5", .index = 15, .description = "DMA1 Channel5 interrupt" },
    .{ .name = "DMA1_CH6", .index = 16, .description = "DMA1 Channel6 interrupt" },
    .{ .name = "DMA1_CH7", .index = 17, .description = "DMA1 Channel 7 interrupt" },
    .{ .name = "ADC1_2", .index = 18, .description = "ADC1 and ADC2 global interrupt" },
    .{ .name = "CAN1_TX", .index = 19, .description = "CAN1 TX interrupts" },
    .{ .name = "CAN1_RX0", .index = 20, .description = "CAN1 RX0 interrupts" },
    .{ .name = "CAN1_RX1", .index = 21, .description = "CAN1 RX1 interrupts" },
    .{ .name = "CAN1_SCE", .index = 22, .description = "CAN1 SCE interrupt" },
    .{ .name = "EXTI9_5", .index = 23, .description = "EXTI Line5 to Line9 interrupts" },
    .{ .name = "TIM1_BRK_TIM15", .index = 24, .description = 
    \\TIM1 Break/TIM15 global
    \\        interrupts
    },
    .{ .name = "TIM1_UP_TIM16", .index = 25, .description = 
    \\TIM1 Update/TIM16 global
    \\        interrupts
    },
    .{ .name = "TIM1_TRG_COM_TIM17", .index = 26, .description = 
    \\TIM1 Trigger and Commutation interrupts and
    \\        TIM17 global interrupt
    },
    .{ .name = "TIM1_CC", .index = 27, .description = "TIM1 Capture Compare interrupt" },
    .{ .name = "TIM2", .index = 28, .description = "TIM2 global interrupt" },
    .{ .name = "TIM3", .index = 29, .description = "TIM3 global interrupt" },
    .{ .name = "TIM4", .index = 30, .description = "TIM4 global interrupt" },
    .{ .name = "I2C1_EV", .index = 31, .description = "I2C1 event interrupt" },
    .{ .name = "I2C1_ER", .index = 32, .description = "I2C1 error interrupt" },
    .{ .name = "I2C2_EV", .index = 33, .description = "I2C2 event interrupt" },
    .{ .name = "I2C2_ER", .index = 34, .description = "I2C2 error interrupt" },
    .{ .name = "SPI1", .index = 35, .description = "SPI1 global interrupt" },
    .{ .name = "SPI2", .index = 36, .description = "SPI2 global interrupt" },
    .{ .name = "USART1", .index = 37, .description = "USART1 global interrupt" },
    .{ .name = "USART2", .index = 38, .description = "USART2 global interrupt" },
    .{ .name = "USART3", .index = 39, .description = "USART3 global interrupt" },
    .{ .name = "EXTI15_10", .index = 40, .description = "EXTI Lines 10 to 15 interrupts" },
    .{ .name = "RTC_ALARM", .index = 41, .description = 
    \\RTC alarms through EXTI line 18
    \\        interrupts
    },
    .{ .name = "DFSDM1_FLT3", .index = 42, .description = "DFSDM1_FLT3 global interrupt" },
    .{ .name = "TIM8_BRK", .index = 43, .description = "TIM8 Break Interrupt" },
    .{ .name = "TIM8_UP", .index = 44, .description = "TIM8 Update Interrupt" },
    .{ .name = "TIM8_TRG_COM", .index = 45, .description = 
    \\TIM8 Trigger and Commutation
    \\        Interrupt
    },
    .{ .name = "TIM8_CC", .index = 46, .description = "TIM8 Capture Compare Interrupt" },
    .{ .name = "ADC3", .index = 47, .description = "ADC3 global interrupt" },
    .{ .name = "FMC", .index = 48, .description = "FMC global Interrupt" },
    .{ .name = "SDMMC1", .index = 49, .description = "SDMMC global Interrupt" },
    .{ .name = "TIM5", .index = 50, .description = "TIM5 global Interrupt" },
    .{ .name = "SPI3", .index = 51, .description = "SPI3 global Interrupt" },
    .{ .name = "UART4", .index = 52, .description = "UART4 global Interrupt" },
    .{ .name = "UART5", .index = 53, .description = "UART5 global Interrupt" },
    .{ .name = "TIM6_DACUNDER", .index = 54, .description = 
    \\TIM6 global and DAC1 and 2 underrun error
    \\        interrupts
    },
    .{ .name = "TIM7", .index = 55, .description = "TIM7 global interrupt" },
    .{ .name = "DMA2_CH1", .index = 56, .description = "DMA2 Channel 1 global Interrupt" },
    .{ .name = "DMA2_CH2", .index = 57, .description = "DMA2 Channel 2 global Interrupt" },
    .{ .name = "DMA2_CH3", .index = 58, .description = "DMA2 Channel 3 global Interrupt" },
    .{ .name = "DMA2_CH4", .index = 59, .description = "DMA2 Channel 4 global Interrupt" },
    .{ .name = "DMA2_CH5", .index = 60, .description = "DMA2 Channel 5 global Interrupt" },
    .{ .name = "DFSDM1_FLT0", .index = 61, .description = "DFSDM1_FLT0 global interrupt" },
    .{ .name = "DFSDM1_FLT1", .index = 62, .description = "DFSDM1_FLT1 global interrupt" },
    .{ .name = "DFSDM1_FLT2", .index = 63, .description = "DFSDM1_FLT2 global interrupt" },
    .{ .name = "COMP", .index = 64, .description = "COMP1 and COMP2 interrupts" },
    .{ .name = "LPTIM1", .index = 65, .description = "LP TIM1 interrupt" },
    .{ .name = "LPTIM2", .index = 66, .description = "LP TIM2 interrupt" },
    .{ .name = "OTG_FS", .index = 67, .description = "USB OTG FS global Interrupt" },
    .{ .name = "DMA2_CH6", .index = 68, .description = "DMA2 Channel 6 global Interrupt" },
    .{ .name = "DMA2_CH7", .index = 69, .description = "DMA2 Channel 7 global Interrupt" },
    .{ .name = "LPUART1", .index = 70, .description = "LPUART1 global interrupt" },
    .{ .name = "QUADSPI", .index = 71, .description = "Quad SPI global interrupt" },
    .{ .name = "I2C3_EV", .index = 72, .description = "I2C3 event interrupt" },
    .{ .name = "I2C3_ER", .index = 73, .description = "I2C3 error interrupt" },
    .{ .name = "SAI1", .index = 74, .description = "SAI1 global interrupt" },
    .{ .name = "SAI2", .index = 75, .description = "SAI2 global interrupt" },
    .{ .name = "SWPMI1", .index = 76, .description = "SWPMI1 global interrupt" },
    .{ .name = "TSC", .index = 77, .description = "TSC global interrupt" },
    .{ .name = "LCD", .index = 78, .description = "LCD global interrupt" },
    .{ .name = "RNG", .index = 80, .description = "RNG and HASH global interrupt" },
    .{ .name = "FPU", .index = 81, .description = "Floating point interrupt" },
    .{ .name = "CRS", .index = 82, .description = "HASH and CRS interrupt" },
};

pub const VectorTable = extern struct {
    const Handler = microzig.interrupt.Handler;
    const unhandled = microzig.interrupt.unhandled;

    initial_stack_pointer: *const anyopaque,
    Reset: Handler,
    NMI: Handler = unhandled,
    HardFault: Handler = unhandled,
    MemManageFault: Handler = unhandled,
    BusFault: Handler = unhandled,
    UsageFault: Handler = unhandled,
    reserved5: [4]u32 = undefined,
    SVCall: Handler = unhandled,
    reserved10: [2]u32 = undefined,
    PendSV: Handler = unhandled,
    SysTick: Handler = unhandled,
    /// Window Watchdog interrupt
    WWDG: Handler = unhandled,
    /// PVD through EXTI line detection
    PVD_PVM: Handler = unhandled,
    /// Tamper and TimeStamp interrupts
    TAMP_STAMP: Handler = unhandled,
    /// RTC Tamper or TimeStamp /CSS on LSE through EXTI line 19 interrupts
    RTC_WKUP: Handler = unhandled,
    /// Flash global interrupt
    FLASH: Handler = unhandled,
    /// RCC global interrupt
    RCC: Handler = unhandled,
    /// EXTI Line 0 interrupt
    EXTI0: Handler = unhandled,
    /// EXTI Line 1 interrupt
    EXTI1: Handler = unhandled,
    /// EXTI Line 2 interrupt
    EXTI2: Handler = unhandled,
    /// EXTI Line 3 interrupt
    EXTI3: Handler = unhandled,
    /// EXTI Line 4 interrupt
    EXTI4: Handler = unhandled,
    /// DMA1 Channel1 global interrupt
    DMA1_CH1: Handler = unhandled,
    /// DMA1 Channel2 global interrupt
    DMA1_CH2: Handler = unhandled,
    /// DMA1 Channel3 interrupt
    DMA1_CH3: Handler = unhandled,
    /// DMA1 Channel4 interrupt
    DMA1_CH4: Handler = unhandled,
    /// DMA1 Channel5 interrupt
    DMA1_CH5: Handler = unhandled,
    /// DMA1 Channel6 interrupt
    DMA1_CH6: Handler = unhandled,
    /// DMA1 Channel 7 interrupt
    DMA1_CH7: Handler = unhandled,
    /// ADC1 and ADC2 global interrupt
    ADC1_2: Handler = unhandled,
    /// CAN1 TX interrupts
    CAN1_TX: Handler = unhandled,
    /// CAN1 RX0 interrupts
    CAN1_RX0: Handler = unhandled,
    /// CAN1 RX1 interrupts
    CAN1_RX1: Handler = unhandled,
    /// CAN1 SCE interrupt
    CAN1_SCE: Handler = unhandled,
    /// EXTI Line5 to Line9 interrupts
    EXTI9_5: Handler = unhandled,
    /// TIM1 Break/TIM15 global interrupts
    TIM1_BRK_TIM15: Handler = unhandled,
    /// TIM1 Update/TIM16 global interrupts
    TIM1_UP_TIM16: Handler = unhandled,
    /// TIM1 Trigger and Commutation interrupts and TIM17 global interrupt
    TIM1_TRG_COM_TIM17: Handler = unhandled,
    /// TIM1 Capture Compare interrupt
    TIM1_CC: Handler = unhandled,
    /// TIM2 global interrupt
    TIM2: Handler = unhandled,
    /// TIM3 global interrupt
    TIM3: Handler = unhandled,
    /// TIM4 global interrupt
    TIM4: Handler = unhandled,
    /// I2C1 event interrupt
    I2C1_EV: Handler = unhandled,
    /// I2C1 error interrupt
    I2C1_ER: Handler = unhandled,
    /// I2C2 event interrupt
    I2C2_EV: Handler = unhandled,
    /// I2C2 error interrupt
    I2C2_ER: Handler = unhandled,
    /// SPI1 global interrupt
    SPI1: Handler = unhandled,
    /// SPI2 global interrupt
    SPI2: Handler = unhandled,
    /// USART1 global interrupt
    USART1: Handler = unhandled,
    /// USART2 global interrupt
    USART2: Handler = unhandled,
    /// USART3 global interrupt
    USART3: Handler = unhandled,
    /// EXTI Lines 10 to 15 interrupts
    EXTI15_10: Handler = unhandled,
    /// RTC alarms through EXTI line 18 interrupts
    RTC_ALARM: Handler = unhandled,
    /// DFSDM1_FLT3 global interrupt
    DFSDM1_FLT3: Handler = unhandled,
    /// TIM8 Break Interrupt
    TIM8_BRK: Handler = unhandled,
    /// TIM8 Update Interrupt
    TIM8_UP: Handler = unhandled,
    /// TIM8 Trigger and Commutation Interrupt
    TIM8_TRG_COM: Handler = unhandled,
    /// TIM8 Capture Compare Interrupt
    TIM8_CC: Handler = unhandled,
    /// ADC3 global interrupt
    ADC3: Handler = unhandled,
    /// FMC global Interrupt
    FMC: Handler = unhandled,
    /// SDMMC global Interrupt
    SDMMC1: Handler = unhandled,
    /// TIM5 global Interrupt
    TIM5: Handler = unhandled,
    /// SPI3 global Interrupt
    SPI3: Handler = unhandled,
    /// UART4 global Interrupt
    UART4: Handler = unhandled,
    /// UART5 global Interrupt
    UART5: Handler = unhandled,
    /// TIM6 global and DAC1 and 2 underrun error interrupts
    TIM6_DACUNDER: Handler = unhandled,
    /// TIM7 global interrupt
    TIM7: Handler = unhandled,
    /// DMA2 Channel 1 global Interrupt
    DMA2_CH1: Handler = unhandled,
    /// DMA2 Channel 2 global Interrupt
    DMA2_CH2: Handler = unhandled,
    /// DMA2 Channel 3 global Interrupt
    DMA2_CH3: Handler = unhandled,
    /// DMA2 Channel 4 global Interrupt
    DMA2_CH4: Handler = unhandled,
    /// DMA2 Channel 5 global Interrupt
    DMA2_CH5: Handler = unhandled,
    /// DFSDM1_FLT0 global interrupt
    DFSDM1_FLT0: Handler = unhandled,
    /// DFSDM1_FLT1 global interrupt
    DFSDM1_FLT1: Handler = unhandled,
    /// DFSDM1_FLT2 global interrupt
    DFSDM1_FLT2: Handler = unhandled,
    /// COMP1 and COMP2 interrupts
    COMP: Handler = unhandled,
    /// LP TIM1 interrupt
    LPTIM1: Handler = unhandled,
    /// LP TIM2 interrupt
    LPTIM2: Handler = unhandled,
    /// USB OTG FS global Interrupt
    OTG_FS: Handler = unhandled,
    /// DMA2 Channel 6 global Interrupt
    DMA2_CH6: Handler = unhandled,
    /// DMA2 Channel 7 global Interrupt
    DMA2_CH7: Handler = unhandled,
    /// LPUART1 global interrupt
    LPUART1: Handler = unhandled,
    /// Quad SPI global interrupt
    QUADSPI: Handler = unhandled,
    /// I2C3 event interrupt
    I2C3_EV: Handler = unhandled,
    /// I2C3 error interrupt
    I2C3_ER: Handler = unhandled,
    /// SAI1 global interrupt
    SAI1: Handler = unhandled,
    /// SAI2 global interrupt
    SAI2: Handler = unhandled,
    /// SWPMI1 global interrupt
    SWPMI1: Handler = unhandled,
    /// TSC global interrupt
    TSC: Handler = unhandled,
    /// LCD global interrupt
    LCD: Handler = unhandled,
    reserved93: [1]u32 = undefined,
    /// RNG and HASH global interrupt
    RNG: Handler = unhandled,
    /// Floating point interrupt
    FPU: Handler = unhandled,
    /// HASH and CRS interrupt
    CRS: Handler = unhandled,
};

pub const peripherals = struct {
    /// General-purpose-timers
    pub const TIM2: *volatile types.peripherals.TIM2 = @ptrFromInt(0x40000000);
    /// General-purpose-timers
    pub const TIM3: *volatile types.peripherals.TIM2 = @ptrFromInt(0x40000400);
    /// General-purpose-timers
    pub const TIM4: *volatile types.peripherals.TIM2 = @ptrFromInt(0x40000800);
    /// General-purpose-timers
    pub const TIM5: *volatile types.peripherals.TIM2 = @ptrFromInt(0x40000c00);
    /// Basic-timers
    pub const TIM6: *volatile types.peripherals.TIM6 = @ptrFromInt(0x40001000);
    /// Basic-timers
    pub const TIM7: *volatile types.peripherals.TIM6 = @ptrFromInt(0x40001400);
    /// Liquid crystal display controller
    pub const LCD: *volatile types.peripherals.LCD = @ptrFromInt(0x40002400);
    /// Real-time clock
    pub const RTC: *volatile types.peripherals.RTC = @ptrFromInt(0x40002800);
    /// System window watchdog
    pub const WWDG: *volatile types.peripherals.WWDG = @ptrFromInt(0x40002c00);
    /// Independent watchdog
    pub const IWDG: *volatile types.peripherals.IWDG = @ptrFromInt(0x40003000);
    /// Serial peripheral interface/Inter-IC sound
    pub const SPI2: *volatile types.peripherals.SPI1 = @ptrFromInt(0x40003800);
    /// Serial peripheral interface/Inter-IC sound
    pub const SPI3: *volatile types.peripherals.SPI1 = @ptrFromInt(0x40003c00);
    /// Universal synchronous asynchronous receiver transmitter
    pub const USART2: *volatile types.peripherals.USART2 = @ptrFromInt(0x40004400);
    /// Universal synchronous asynchronous receiver transmitter
    pub const USART3: *volatile types.peripherals.USART3 = @ptrFromInt(0x40004800);
    /// Universal synchronous asynchronous receiver transmitter
    pub const UART4: *volatile types.peripherals.UART4 = @ptrFromInt(0x40004c00);
    /// Universal synchronous asynchronous receiver transmitter
    pub const UART5: *volatile types.peripherals.UART4 = @ptrFromInt(0x40005000);
    /// Inter-integrated circuit
    pub const I2C1: *volatile types.peripherals.I2C1 = @ptrFromInt(0x40005400);
    /// Inter-integrated circuit
    pub const I2C2: *volatile types.peripherals.I2C1 = @ptrFromInt(0x40005800);
    /// Inter-integrated circuit
    pub const I2C3: *volatile types.peripherals.I2C1 = @ptrFromInt(0x40005c00);
    /// Clock recovery system
    pub const CRS: *volatile types.peripherals.CRS = @ptrFromInt(0x40006000);
    /// Controller area network
    pub const CAN1: *volatile types.peripherals.CAN1 = @ptrFromInt(0x40006400);
    /// Power control
    pub const PWR: *volatile types.peripherals.PWR = @ptrFromInt(0x40007000);
    /// Digital-to-analog converter
    pub const DAC: *volatile types.peripherals.DAC = @ptrFromInt(0x40007400);
    /// Operational amplifiers
    pub const OPAMP: *volatile types.peripherals.OPAMP = @ptrFromInt(0x40007800);
    /// Low power timer
    pub const LPTIM1: *volatile types.peripherals.LPTIM1 = @ptrFromInt(0x40007c00);
    /// Universal synchronous asynchronous receiver transmitter
    pub const LPUART1: *volatile types.peripherals.LPUART1 = @ptrFromInt(0x40008000);
    /// Single Wire Protocol Master Interface
    pub const SWPMI1: *volatile types.peripherals.SWPMI1 = @ptrFromInt(0x40008800);
    /// Low power timer
    pub const LPTIM2: *volatile types.peripherals.LPTIM1 = @ptrFromInt(0x40009400);
    /// System configuration controller
    pub const SYSCFG: *volatile types.peripherals.SYSCFG = @ptrFromInt(0x40010000);
    /// Voltage reference buffer
    pub const VREFBUF: *volatile types.peripherals.VREFBUF = @ptrFromInt(0x40010030);
    /// Comparator
    pub const COMP: *volatile types.peripherals.COMP = @ptrFromInt(0x40010200);
    /// External interrupt/event controller
    pub const EXTI: *volatile types.peripherals.EXTI = @ptrFromInt(0x40010400);
    /// Firewall
    pub const FIREWALL: *volatile types.peripherals.FIREWALL = @ptrFromInt(0x40011c00);
    /// Secure digital input/output interface
    pub const SDMMC1: *volatile types.peripherals.SDMMC1 = @ptrFromInt(0x40012800);
    /// Advanced-timers
    pub const TIM1: *volatile types.peripherals.TIM1 = @ptrFromInt(0x40012c00);
    /// Serial peripheral interface/Inter-IC sound
    pub const SPI1: *volatile types.peripherals.SPI1 = @ptrFromInt(0x40013000);
    /// Advanced-timers
    pub const TIM8: *volatile types.peripherals.TIM8 = @ptrFromInt(0x40013400);
    /// Universal synchronous asynchronous receiver transmitter
    pub const USART1: *volatile types.peripherals.USART1 = @ptrFromInt(0x40013800);
    /// General purpose timers
    pub const TIM15: *volatile types.peripherals.TIM15 = @ptrFromInt(0x40014000);
    /// General purpose timers
    pub const TIM16: *volatile types.peripherals.TIM16 = @ptrFromInt(0x40014400);
    /// General purpose timers
    pub const TIM17: *volatile types.peripherals.TIM16 = @ptrFromInt(0x40014800);
    /// Serial audio interface
    pub const SAI1: *volatile types.peripherals.SAI1 = @ptrFromInt(0x40015400);
    /// Serial audio interface
    pub const SAI2: *volatile types.peripherals.SAI1 = @ptrFromInt(0x40015800);
    /// Digital filter for sigma delta modulators
    pub const DFSDM1: *volatile types.peripherals.DFSDM1 = @ptrFromInt(0x40016000);
    /// Direct memory access controller
    pub const DMA1: *volatile types.peripherals.DMA1 = @ptrFromInt(0x40020000);
    /// Direct memory access controller
    pub const DMA2: *volatile types.peripherals.DMA1 = @ptrFromInt(0x40020400);
    /// Reset and clock control
    pub const RCC: *volatile types.peripherals.RCC = @ptrFromInt(0x40021000);
    /// Flash
    pub const FLASH: *volatile types.peripherals.FLASH = @ptrFromInt(0x40022000);
    /// Cyclic redundancy check calculation unit
    pub const CRC: *volatile types.peripherals.CRC = @ptrFromInt(0x40023000);
    /// Touch sensing controller
    pub const TSC: *volatile types.peripherals.TSC = @ptrFromInt(0x40024000);
    /// General-purpose I/Os
    pub const GPIOA: *volatile types.peripherals.GPIOA = @ptrFromInt(0x48000000);
    /// General-purpose I/Os
    pub const GPIOB: *volatile types.peripherals.GPIOB = @ptrFromInt(0x48000400);
    /// General-purpose I/Os
    pub const GPIOC: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48000800);
    /// General-purpose I/Os
    pub const GPIOD: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48000c00);
    /// General-purpose I/Os
    pub const GPIOE: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48001000);
    /// General-purpose I/Os
    pub const GPIOF: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48001400);
    /// General-purpose I/Os
    pub const GPIOG: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48001800);
    /// General-purpose I/Os
    pub const GPIOH: *volatile types.peripherals.GPIOC = @ptrFromInt(0x48001c00);
    /// USB on the go full speed
    pub const OTG_FS_GLOBAL: *volatile types.peripherals.OTG_FS_GLOBAL = @ptrFromInt(0x50000000);
    /// USB on the go full speed
    pub const OTG_FS_HOST: *volatile types.peripherals.OTG_FS_HOST = @ptrFromInt(0x50000400);
    /// USB on the go full speed
    pub const OTG_FS_DEVICE: *volatile types.peripherals.OTG_FS_DEVICE = @ptrFromInt(0x50000800);
    /// USB on the go full speed
    pub const OTG_FS_PWRCLK: *volatile types.peripherals.OTG_FS_PWRCLK = @ptrFromInt(0x50000e00);
    /// Analog-to-Digital Converter
    pub const ADC1: *volatile types.peripherals.ADC1 = @ptrFromInt(0x50040000);
    /// Analog-to-Digital Converter
    pub const ADC2: *volatile types.peripherals.ADC1 = @ptrFromInt(0x50040100);
    /// Analog-to-Digital Converter
    pub const ADC3: *volatile types.peripherals.ADC1 = @ptrFromInt(0x50040200);
    /// Analog-to-Digital Converter
    pub const ADC_Common: *volatile types.peripherals.ADC_Common = @ptrFromInt(0x50040300);
    /// Digital camera interface
    pub const DCMI: *volatile types.peripherals.DCMI = @ptrFromInt(0x50050000);
    /// Advanced encryption standard hardware accelerator
    pub const AES: *volatile types.peripherals.AES = @ptrFromInt(0x50060000);
    /// Random number generator
    pub const RNG: *volatile types.peripherals.RNG = @ptrFromInt(0x50060800);
    /// Flexible memory controller
    pub const FMC: *volatile types.peripherals.FMC = @ptrFromInt(0xa0000000);
    /// QuadSPI interface
    pub const QUADSPI: *volatile types.peripherals.QUADSPI = @ptrFromInt(0xa0001000);
    /// Debug support
    pub const DBGMCU: *volatile types.peripherals.DBGMCU = @ptrFromInt(0xe0042000);
};
