const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Reset and clock control
pub const RCC = extern struct {
    /// Clock control register
    /// offset: 0x00
    CR: mmio.Mmio(packed struct(u32) {
        /// MSI clock enable
        MSION: u1,
        /// MSI clock ready flag
        MSIRDY: u1,
        /// MSI clock PLL enable
        MSIPLLEN: u1,
        /// MSI clock range selection
        MSIRGSEL: u1,
        /// MSI clock ranges
        MSIRANGE: u4,
        /// HSI clock enable
        HSION: u1,
        /// HSI always enable for peripheral kernels
        HSIKERON: u1,
        /// HSI clock ready flag
        HSIRDY: u1,
        /// HSI automatic start from Stop
        HSIASFS: u1,
        reserved16: u4 = 0,
        /// HSE clock enable
        HSEON: u1,
        /// HSE clock ready flag
        HSERDY: u1,
        /// HSE crystal oscillator bypass
        HSEBYP: u1,
        /// Clock security system enable
        CSSON: u1,
        reserved24: u4 = 0,
        /// Main PLL enable
        PLLON: u1,
        /// Main PLL clock ready flag
        PLLRDY: u1,
        /// SAI1 PLL enable
        PLLSAI1ON: u1,
        /// SAI1 PLL clock ready flag
        PLLSAI1RDY: u1,
        /// SAI2 PLL enable
        PLLSAI2ON: u1,
        /// SAI2 PLL clock ready flag
        PLLSAI2RDY: u1,
        padding: u2 = 0,
    }),
    /// Internal clock sources calibration register
    /// offset: 0x04
    ICSCR: mmio.Mmio(packed struct(u32) {
        /// MSI clock calibration
        MSICAL: u8,
        /// MSI clock trimming
        MSITRIM: u8,
        /// HSI clock calibration
        HSICAL: u8,
        /// HSI clock trimming
        HSITRIM: u7,
        padding: u1 = 0,
    }),
    /// Clock configuration register
    /// offset: 0x08
    CFGR: mmio.Mmio(packed struct(u32) {
        /// System clock switch
        SW: u2,
        /// System clock switch status
        SWS: u2,
        /// AHB prescaler
        HPRE: u4,
        /// PB low-speed prescaler (APB1)
        PPRE1: u3,
        /// APB high-speed prescaler (APB2)
        PPRE2: u3,
        reserved15: u1 = 0,
        /// Wakeup from Stop and CSS backup clock selection
        STOPWUCK: u1,
        reserved24: u8 = 0,
        /// Microcontroller clock output
        MCOSEL: u3,
        reserved28: u1 = 0,
        /// Microcontroller clock output prescaler
        MCOPRE: u3,
        padding: u1 = 0,
    }),
    /// PLL configuration register
    /// offset: 0x0c
    PLLCFGR: mmio.Mmio(packed struct(u32) {
        /// Main PLL, PLLSAI1 and PLLSAI2 entry clock source
        PLLSRC: u2,
        reserved4: u2 = 0,
        /// Division factor for the main PLL and audio PLL (PLLSAI1 and PLLSAI2) input clock
        PLLM: u3,
        reserved8: u1 = 0,
        /// Main PLL multiplication factor for VCO
        PLLN: u7,
        reserved16: u1 = 0,
        /// Main PLL PLLSAI3CLK output enable
        PLLPEN: u1,
        /// Main PLL division factor for PLLSAI3CLK (SAI1 and SAI2 clock)
        PLLP: u1,
        reserved20: u2 = 0,
        /// Main PLL PLLUSB1CLK output enable
        PLLQEN: u1,
        /// Main PLL division factor for PLLUSB1CLK(48 MHz clock)
        PLLQ: u2,
        reserved24: u1 = 0,
        /// Main PLL PLLCLK output enable
        PLLREN: u1,
        /// Main PLL division factor for PLLCLK (system clock)
        PLLR: u2,
        /// Main PLL division factor for PLLSAI2CLK
        PLLPDIV: u5,
    }),
    /// PLLSAI1 configuration register
    /// offset: 0x10
    PLLSAI1CFGR: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// SAI1PLL multiplication factor for VCO
        PLLSAI1N: u7,
        reserved16: u1 = 0,
        /// SAI1PLL PLLSAI1CLK output enable
        PLLSAI1PEN: u1,
        /// SAI1PLL division factor for PLLSAI1CLK (SAI1 or SAI2 clock)
        PLLSAI1P: u1,
        reserved20: u2 = 0,
        /// SAI1PLL PLLUSB2CLK output enable
        PLLSAI1QEN: u1,
        /// SAI1PLL division factor for PLLUSB2CLK (48 MHz clock)
        PLLSAI1Q: u2,
        reserved24: u1 = 0,
        /// PLLSAI1 PLLADC1CLK output enable
        PLLSAI1REN: u1,
        /// PLLSAI1 division factor for PLLADC1CLK (ADC clock)
        PLLSAI1R: u2,
        /// PLLSAI1 division factor for PLLSAI1CLK
        PLLSAI1PDIV: u5,
    }),
    /// PLLSAI2 configuration register
    /// offset: 0x14
    PLLSAI2CFGR: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// SAI2PLL multiplication factor for VCO
        PLLSAI2N: u7,
        reserved16: u1 = 0,
        /// SAI2PLL PLLSAI2CLK output enable
        PLLSAI2PEN: u1,
        /// SAI1PLL division factor for PLLSAI2CLK (SAI1 or SAI2 clock)
        PLLSAI2P: u1,
        reserved24: u6 = 0,
        /// PLLSAI2 PLLADC2CLK output enable
        PLLSAI2REN: u1,
        /// PLLSAI2 division factor for PLLADC2CLK (ADC clock)
        PLLSAI2R: u2,
        /// PLLSAI2 division factor for PLLSAI2CLK
        PLLSAI2PDIV: u5,
    }),
    /// Clock interrupt enable register
    /// offset: 0x18
    CIER: mmio.Mmio(packed struct(u32) {
        /// LSI ready interrupt enable
        LSIRDYIE: u1,
        /// LSE ready interrupt enable
        LSERDYIE: u1,
        /// MSI ready interrupt enable
        MSIRDYIE: u1,
        /// HSI ready interrupt enable
        HSIRDYIE: u1,
        /// HSE ready interrupt enable
        HSERDYIE: u1,
        /// PLL ready interrupt enable
        PLLRDYIE: u1,
        /// PLLSAI1 ready interrupt enable
        PLLSAI1RDYIE: u1,
        /// PLLSAI2 ready interrupt enable
        PLLSAI2RDYIE: u1,
        reserved9: u1 = 0,
        /// LSE clock security system interrupt enable
        LSECSSIE: u1,
        /// HSI48 ready interrupt enable
        HSI48RDYIE: u1,
        padding: u21 = 0,
    }),
    /// Clock interrupt flag register
    /// offset: 0x1c
    CIFR: mmio.Mmio(packed struct(u32) {
        /// LSI ready interrupt flag
        LSIRDYF: u1,
        /// LSE ready interrupt flag
        LSERDYF: u1,
        /// MSI ready interrupt flag
        MSIRDYF: u1,
        /// HSI ready interrupt flag
        HSIRDYF: u1,
        /// HSE ready interrupt flag
        HSERDYF: u1,
        /// PLL ready interrupt flag
        PLLRDYF: u1,
        /// PLLSAI1 ready interrupt flag
        PLLSAI1RDYF: u1,
        /// PLLSAI2 ready interrupt flag
        PLLSAI2RDYF: u1,
        /// Clock security system interrupt flag
        CSSF: u1,
        /// LSE Clock security system interrupt flag
        LSECSSF: u1,
        /// HSI48 ready interrupt flag
        HSI48RDYF: u1,
        padding: u21 = 0,
    }),
    /// Clock interrupt clear register
    /// offset: 0x20
    CICR: mmio.Mmio(packed struct(u32) {
        /// LSI ready interrupt clear
        LSIRDYC: u1,
        /// LSE ready interrupt clear
        LSERDYC: u1,
        /// MSI ready interrupt clear
        MSIRDYC: u1,
        /// HSI ready interrupt clear
        HSIRDYC: u1,
        /// HSE ready interrupt clear
        HSERDYC: u1,
        /// PLL ready interrupt clear
        PLLRDYC: u1,
        /// PLLSAI1 ready interrupt clear
        PLLSAI1RDYC: u1,
        /// PLLSAI2 ready interrupt clear
        PLLSAI2RDYC: u1,
        /// Clock security system interrupt clear
        CSSC: u1,
        /// LSE Clock security system interrupt clear
        LSECSSC: u1,
        /// HSI48 oscillator ready interrupt clear
        HSI48RDYC: u1,
        padding: u21 = 0,
    }),
    /// offset: 0x24
    reserved36: [4]u8,
    /// AHB1 peripheral reset register
    /// offset: 0x28
    AHB1RSTR: mmio.Mmio(packed struct(u32) {
        /// DMA1 reset
        DMA1RST: u1,
        /// DMA2 reset
        DMA2RST: u1,
        reserved8: u6 = 0,
        /// Flash memory interface reset
        FLASHRST: u1,
        reserved12: u3 = 0,
        /// CRC reset
        CRCRST: u1,
        reserved16: u3 = 0,
        /// Touch Sensing Controller reset
        TSCRST: u1,
        /// DMA2D reset
        DMA2DRST: u1,
        padding: u14 = 0,
    }),
    /// AHB2 peripheral reset register
    /// offset: 0x2c
    AHB2RSTR: mmio.Mmio(packed struct(u32) {
        /// IO port A reset
        GPIOARST: u1,
        /// IO port B reset
        GPIOBRST: u1,
        /// IO port C reset
        GPIOCRST: u1,
        /// IO port D reset
        GPIODRST: u1,
        /// IO port E reset
        GPIOERST: u1,
        /// IO port F reset
        GPIOFRST: u1,
        /// IO port G reset
        GPIOGRST: u1,
        /// IO port H reset
        GPIOHRST: u1,
        /// IO port I reset
        GPIOIRST: u1,
        reserved12: u3 = 0,
        /// USB OTG FS reset
        OTGFSRST: u1,
        /// ADC reset
        ADCRST: u1,
        /// Digital Camera Interface reset
        DCMIRST: u1,
        reserved16: u1 = 0,
        /// AES hardware accelerator reset
        AESRST: u1,
        /// Hash reset
        HASH1RST: u1,
        /// Random number generator reset
        RNGRST: u1,
        padding: u13 = 0,
    }),
    /// AHB3 peripheral reset register
    /// offset: 0x30
    AHB3RSTR: mmio.Mmio(packed struct(u32) {
        /// Flexible memory controller reset
        FMCRST: u1,
        reserved8: u7 = 0,
        /// Quad SPI memory interface reset
        QSPIRST: u1,
        padding: u23 = 0,
    }),
    /// offset: 0x34
    reserved52: [4]u8,
    /// APB1 peripheral reset register 1
    /// offset: 0x38
    APB1RSTR1: mmio.Mmio(packed struct(u32) {
        /// TIM2 timer reset
        TIM2RST: u1,
        /// TIM3 timer reset
        TIM3RST: u1,
        /// TIM3 timer reset
        TIM4RST: u1,
        /// TIM5 timer reset
        TIM5RST: u1,
        /// TIM6 timer reset
        TIM6RST: u1,
        /// TIM7 timer reset
        TIM7RST: u1,
        reserved9: u3 = 0,
        /// LCD interface reset
        LCDRST: u1,
        reserved14: u4 = 0,
        /// SPI2 reset
        SPI2RST: u1,
        /// SPI3 reset
        SPI3RST: u1,
        reserved17: u1 = 0,
        /// USART2 reset
        USART2RST: u1,
        /// USART3 reset
        USART3RST: u1,
        /// UART4 reset
        UART4RST: u1,
        /// UART5 reset
        UART5RST: u1,
        /// I2C1 reset
        I2C1RST: u1,
        /// I2C2 reset
        I2C2RST: u1,
        /// I2C3 reset
        I2C3RST: u1,
        /// CRS reset
        CRSRST: u1,
        /// CAN1 reset
        CAN1RST: u1,
        /// CAN2 reset
        CAN2RST: u1,
        reserved28: u1 = 0,
        /// Power interface reset
        PWRRST: u1,
        /// DAC1 interface reset
        DAC1RST: u1,
        /// OPAMP interface reset
        OPAMPRST: u1,
        /// Low Power Timer 1 reset
        LPTIM1RST: u1,
    }),
    /// APB1 peripheral reset register 2
    /// offset: 0x3c
    APB1RSTR2: mmio.Mmio(packed struct(u32) {
        /// Low-power UART 1 reset
        LPUART1RST: u1,
        /// I2C4 reset
        I2C4RST: u1,
        /// Single wire protocol reset
        SWPMI1RST: u1,
        reserved5: u2 = 0,
        /// Low-power timer 2 reset
        LPTIM2RST: u1,
        padding: u26 = 0,
    }),
    /// APB2 peripheral reset register
    /// offset: 0x40
    APB2RSTR: mmio.Mmio(packed struct(u32) {
        /// System configuration (SYSCFG) reset
        SYSCFGRST: u1,
        reserved10: u9 = 0,
        /// SDMMC reset
        SDMMCRST: u1,
        /// TIM1 timer reset
        TIM1RST: u1,
        /// SPI1 reset
        SPI1RST: u1,
        /// TIM8 timer reset
        TIM8RST: u1,
        /// USART1 reset
        USART1RST: u1,
        reserved16: u1 = 0,
        /// TIM15 timer reset
        TIM15RST: u1,
        /// TIM16 timer reset
        TIM16RST: u1,
        /// TIM17 timer reset
        TIM17RST: u1,
        reserved21: u2 = 0,
        /// Serial audio interface 1 (SAI1) reset
        SAI1RST: u1,
        /// Serial audio interface 2 (SAI2) reset
        SAI2RST: u1,
        reserved24: u1 = 0,
        /// Digital filters for sigma-delata modulators (DFSDM) reset
        DFSDMRST: u1,
        padding: u7 = 0,
    }),
    /// offset: 0x44
    reserved68: [4]u8,
    /// AHB1 peripheral clock enable register
    /// offset: 0x48
    AHB1ENR: mmio.Mmio(packed struct(u32) {
        /// DMA1 clock enable
        DMA1EN: u1,
        /// DMA2 clock enable
        DMA2EN: u1,
        reserved8: u6 = 0,
        /// Flash memory interface clock enable
        FLASHEN: u1,
        reserved12: u3 = 0,
        /// CRC clock enable
        CRCEN: u1,
        reserved16: u3 = 0,
        /// Touch Sensing Controller clock enable
        TSCEN: u1,
        /// DMA2D clock enable
        DMA2DEN: u1,
        padding: u14 = 0,
    }),
    /// AHB2 peripheral clock enable register
    /// offset: 0x4c
    AHB2ENR: mmio.Mmio(packed struct(u32) {
        /// IO port A clock enable
        GPIOAEN: u1,
        /// IO port B clock enable
        GPIOBEN: u1,
        /// IO port C clock enable
        GPIOCEN: u1,
        /// IO port D clock enable
        GPIODEN: u1,
        /// IO port E clock enable
        GPIOEEN: u1,
        /// IO port F clock enable
        GPIOFEN: u1,
        /// IO port G clock enable
        GPIOGEN: u1,
        /// IO port H clock enable
        GPIOHEN: u1,
        /// IO port I clock enable
        GPIOIEN: u1,
        reserved12: u3 = 0,
        /// OTG full speed clock enable
        OTGFSEN: u1,
        /// ADC clock enable
        ADCEN: u1,
        /// DCMI clock enable
        DCMIEN: u1,
        reserved16: u1 = 0,
        /// AES accelerator clock enable
        AESEN: u1,
        /// HASH clock enable
        HASH1EN: u1,
        /// Random Number Generator clock enable
        RNGEN: u1,
        padding: u13 = 0,
    }),
    /// AHB3 peripheral clock enable register
    /// offset: 0x50
    AHB3ENR: mmio.Mmio(packed struct(u32) {
        /// Flexible memory controller clock enable
        FMCEN: u1,
        reserved8: u7 = 0,
        /// QSPIEN
        QSPIEN: u1,
        padding: u23 = 0,
    }),
    /// offset: 0x54
    reserved84: [4]u8,
    /// APB1ENR1
    /// offset: 0x58
    APB1ENR1: mmio.Mmio(packed struct(u32) {
        /// TIM2 timer clock enable
        TIM2EN: u1,
        /// TIM3 timer clock enable
        TIM3EN: u1,
        /// TIM4 timer clock enable
        TIM4EN: u1,
        /// TIM5 timer clock enable
        TIM5EN: u1,
        /// TIM6 timer clock enable
        TIM6EN: u1,
        /// TIM7 timer clock enable
        TIM7EN: u1,
        reserved9: u3 = 0,
        /// LCD clock enable
        LCDEN: u1,
        /// RTC APB clock enable
        RTCAPBEN: u1,
        /// Window watchdog clock enable
        WWDGEN: u1,
        reserved14: u2 = 0,
        /// SPI2 clock enable
        SPI2EN: u1,
        /// SPI3 clock enable
        SP3EN: u1,
        reserved17: u1 = 0,
        /// USART2 clock enable
        USART2EN: u1,
        /// USART3 clock enable
        USART3EN: u1,
        /// UART4 clock enable
        UART4EN: u1,
        /// UART5 clock enable
        UART5EN: u1,
        /// I2C1 clock enable
        I2C1EN: u1,
        /// I2C2 clock enable
        I2C2EN: u1,
        /// I2C3 clock enable
        I2C3EN: u1,
        /// Clock Recovery System clock enable
        CRSEN: u1,
        /// CAN1 clock enable
        CAN1EN: u1,
        /// CAN2 clock enable
        CAN2EN: u1,
        reserved28: u1 = 0,
        /// Power interface clock enable
        PWREN: u1,
        /// DAC1 interface clock enable
        DAC1EN: u1,
        /// OPAMP interface clock enable
        OPAMPEN: u1,
        /// Low power timer 1 clock enable
        LPTIM1EN: u1,
    }),
    /// APB1 peripheral clock enable register 2
    /// offset: 0x5c
    APB1ENR2: mmio.Mmio(packed struct(u32) {
        /// Low power UART 1 clock enable
        LPUART1EN: u1,
        /// I2C4 clock enable
        I2C4EN: u1,
        /// Single wire protocol clock enable
        SWPMI1EN: u1,
        reserved5: u2 = 0,
        /// LPTIM2EN
        LPTIM2EN: u1,
        padding: u26 = 0,
    }),
    /// APB2ENR
    /// offset: 0x60
    APB2ENR: mmio.Mmio(packed struct(u32) {
        /// SYSCFG clock enable
        SYSCFGEN: u1,
        reserved7: u6 = 0,
        /// Firewall clock enable
        FIREWALLEN: u1,
        reserved10: u2 = 0,
        /// SDMMC clock enable
        SDMMCEN: u1,
        /// TIM1 timer clock enable
        TIM1EN: u1,
        /// SPI1 clock enable
        SPI1EN: u1,
        /// TIM8 timer clock enable
        TIM8EN: u1,
        /// USART1clock enable
        USART1EN: u1,
        reserved16: u1 = 0,
        /// TIM15 timer clock enable
        TIM15EN: u1,
        /// TIM16 timer clock enable
        TIM16EN: u1,
        /// TIM17 timer clock enable
        TIM17EN: u1,
        reserved21: u2 = 0,
        /// SAI1 clock enable
        SAI1EN: u1,
        /// SAI2 clock enable
        SAI2EN: u1,
        reserved24: u1 = 0,
        /// DFSDM timer clock enable
        DFSDMEN: u1,
        padding: u7 = 0,
    }),
    /// offset: 0x64
    reserved100: [4]u8,
    /// AHB1 peripheral clocks enable in Sleep and Stop modes register
    /// offset: 0x68
    AHB1SMENR: mmio.Mmio(packed struct(u32) {
        /// DMA1 clocks enable during Sleep and Stop modes
        DMA1SMEN: u1,
        /// DMA2 clocks enable during Sleep and Stop modes
        DMA2SMEN: u1,
        reserved8: u6 = 0,
        /// Flash memory interface clocks enable during Sleep and Stop modes
        FLASHSMEN: u1,
        /// SRAM1 interface clocks enable during Sleep and Stop modes
        SRAM1SMEN: u1,
        reserved12: u2 = 0,
        /// CRCSMEN
        CRCSMEN: u1,
        reserved16: u3 = 0,
        /// Touch Sensing Controller clocks enable during Sleep and Stop modes
        TSCSMEN: u1,
        /// DMA2D clock enable during Sleep and Stop modes
        DMA2DSMEN: u1,
        padding: u14 = 0,
    }),
    /// AHB2 peripheral clocks enable in Sleep and Stop modes register
    /// offset: 0x6c
    AHB2SMENR: mmio.Mmio(packed struct(u32) {
        /// IO port A clocks enable during Sleep and Stop modes
        GPIOASMEN: u1,
        /// IO port B clocks enable during Sleep and Stop modes
        GPIOBSMEN: u1,
        /// IO port C clocks enable during Sleep and Stop modes
        GPIOCSMEN: u1,
        /// IO port D clocks enable during Sleep and Stop modes
        GPIODSMEN: u1,
        /// IO port E clocks enable during Sleep and Stop modes
        GPIOESMEN: u1,
        /// IO port F clocks enable during Sleep and Stop modes
        GPIOFSMEN: u1,
        /// IO port G clocks enable during Sleep and Stop modes
        GPIOGSMEN: u1,
        /// IO port H clocks enable during Sleep and Stop modes
        GPIOHSMEN: u1,
        /// IO port I clocks enable during Sleep and Stop modes
        GPIOISMEN: u1,
        /// SRAM2 interface clocks enable during Sleep and Stop modes
        SRAM2SMEN: u1,
        reserved12: u2 = 0,
        /// OTG full speed clocks enable during Sleep and Stop modes
        OTGFSSMEN: u1,
        /// ADC clocks enable during Sleep and Stop modes
        ADCFSSMEN: u1,
        /// DCMI clock enable during Sleep and Stop modes
        DCMISMEN: u1,
        reserved16: u1 = 0,
        /// AES accelerator clocks enable during Sleep and Stop modes
        AESSMEN: u1,
        /// HASH clock enable during Sleep and Stop modes
        HASH1SMEN: u1,
        /// Random Number Generator clocks enable during Sleep and Stop modes
        RNGSMEN: u1,
        padding: u13 = 0,
    }),
    /// AHB3 peripheral clocks enable in Sleep and Stop modes register
    /// offset: 0x70
    AHB3SMENR: mmio.Mmio(packed struct(u32) {
        /// Flexible memory controller clocks enable during Sleep and Stop modes
        FMCSMEN: u1,
        reserved8: u7 = 0,
        /// QSPISMEN
        QSPISMEN: u1,
        padding: u23 = 0,
    }),
    /// offset: 0x74
    reserved116: [4]u8,
    /// APB1SMENR1
    /// offset: 0x78
    APB1SMENR1: mmio.Mmio(packed struct(u32) {
        /// TIM2 timer clocks enable during Sleep and Stop modes
        TIM2SMEN: u1,
        /// TIM3 timer clocks enable during Sleep and Stop modes
        TIM3SMEN: u1,
        /// TIM4 timer clocks enable during Sleep and Stop modes
        TIM4SMEN: u1,
        /// TIM5 timer clocks enable during Sleep and Stop modes
        TIM5SMEN: u1,
        /// TIM6 timer clocks enable during Sleep and Stop modes
        TIM6SMEN: u1,
        /// TIM7 timer clocks enable during Sleep and Stop modes
        TIM7SMEN: u1,
        reserved9: u3 = 0,
        /// LCD clocks enable during Sleep and Stop modes
        LCDSMEN: u1,
        /// RTC APB clock enable during Sleep and Stop modes
        RTCAPBSMEN: u1,
        /// Window watchdog clocks enable during Sleep and Stop modes
        WWDGSMEN: u1,
        reserved14: u2 = 0,
        /// SPI2 clocks enable during Sleep and Stop modes
        SPI2SMEN: u1,
        /// SPI3 clocks enable during Sleep and Stop modes
        SP3SMEN: u1,
        reserved17: u1 = 0,
        /// USART2 clocks enable during Sleep and Stop modes
        USART2SMEN: u1,
        /// USART3 clocks enable during Sleep and Stop modes
        USART3SMEN: u1,
        /// UART4 clocks enable during Sleep and Stop modes
        UART4SMEN: u1,
        /// UART5 clocks enable during Sleep and Stop modes
        UART5SMEN: u1,
        /// I2C1 clocks enable during Sleep and Stop modes
        I2C1SMEN: u1,
        /// I2C2 clocks enable during Sleep and Stop modes
        I2C2SMEN: u1,
        /// I2C3 clocks enable during Sleep and Stop modes
        I2C3SMEN: u1,
        reserved25: u1 = 0,
        /// CAN1 clocks enable during Sleep and Stop modes
        CAN1SMEN: u1,
        /// CAN2 clocks enable during Sleep and Stop modes
        CAN2SMEN: u1,
        reserved28: u1 = 0,
        /// Power interface clocks enable during Sleep and Stop modes
        PWRSMEN: u1,
        /// DAC1 interface clocks enable during Sleep and Stop modes
        DAC1SMEN: u1,
        /// OPAMP interface clocks enable during Sleep and Stop modes
        OPAMPSMEN: u1,
        /// Low power timer 1 clocks enable during Sleep and Stop modes
        LPTIM1SMEN: u1,
    }),
    /// APB1 peripheral clocks enable in Sleep and Stop modes register 2
    /// offset: 0x7c
    APB1SMENR2: mmio.Mmio(packed struct(u32) {
        /// Low power UART 1 clocks enable during Sleep and Stop modes
        LPUART1SMEN: u1,
        /// I2C4 clocks enable during Sleep and Stop modes
        I2C4SMEN: u1,
        /// Single wire protocol clocks enable during Sleep and Stop modes
        SWPMI1SMEN: u1,
        reserved5: u2 = 0,
        /// LPTIM2SMEN
        LPTIM2SMEN: u1,
        padding: u26 = 0,
    }),
    /// APB2SMENR
    /// offset: 0x80
    APB2SMENR: mmio.Mmio(packed struct(u32) {
        /// SYSCFG clocks enable during Sleep and Stop modes
        SYSCFGSMEN: u1,
        reserved10: u9 = 0,
        /// SDMMC clocks enable during Sleep and Stop modes
        SDMMCSMEN: u1,
        /// TIM1 timer clocks enable during Sleep and Stop modes
        TIM1SMEN: u1,
        /// SPI1 clocks enable during Sleep and Stop modes
        SPI1SMEN: u1,
        /// TIM8 timer clocks enable during Sleep and Stop modes
        TIM8SMEN: u1,
        /// USART1clocks enable during Sleep and Stop modes
        USART1SMEN: u1,
        reserved16: u1 = 0,
        /// TIM15 timer clocks enable during Sleep and Stop modes
        TIM15SMEN: u1,
        /// TIM16 timer clocks enable during Sleep and Stop modes
        TIM16SMEN: u1,
        /// TIM17 timer clocks enable during Sleep and Stop modes
        TIM17SMEN: u1,
        reserved21: u2 = 0,
        /// SAI1 clocks enable during Sleep and Stop modes
        SAI1SMEN: u1,
        /// SAI2 clocks enable during Sleep and Stop modes
        SAI2SMEN: u1,
        reserved24: u1 = 0,
        /// DFSDM timer clocks enable during Sleep and Stop modes
        DFSDMSMEN: u1,
        padding: u7 = 0,
    }),
    /// offset: 0x84
    reserved132: [4]u8,
    /// CCIPR
    /// offset: 0x88
    CCIPR: mmio.Mmio(packed struct(u32) {
        /// USART1 clock source selection
        USART1SEL: u2,
        /// USART2 clock source selection
        USART2SEL: u2,
        /// USART3 clock source selection
        USART3SEL: u2,
        /// UART4 clock source selection
        UART4SEL: u2,
        /// UART5 clock source selection
        UART5SEL: u2,
        /// LPUART1 clock source selection
        LPUART1SEL: u2,
        /// I2C1 clock source selection
        I2C1SEL: u2,
        /// I2C2 clock source selection
        I2C2SEL: u2,
        /// I2C3 clock source selection
        I2C3SEL: u2,
        /// Low power timer 1 clock source selection
        LPTIM1SEL: u2,
        /// Low power timer 2 clock source selection
        LPTIM2SEL: u2,
        /// SAI1 clock source selection
        SAI1SEL: u2,
        /// SAI2 clock source selection
        SAI2SEL: u2,
        /// 48 MHz clock source selection
        CLK48SEL: u2,
        /// ADCs clock source selection
        ADCSEL: u2,
        /// SWPMI1 clock source selection
        SWPMI1SEL: u1,
        /// DFSDM clock source selection
        DFSDMSEL: u1,
    }),
    /// offset: 0x8c
    reserved140: [4]u8,
    /// BDCR
    /// offset: 0x90
    BDCR: mmio.Mmio(packed struct(u32) {
        /// LSE oscillator enable
        LSEON: u1,
        /// LSE oscillator ready
        LSERDY: u1,
        /// LSE oscillator bypass
        LSEBYP: u1,
        /// SE oscillator drive capability
        LSEDRV: u2,
        /// LSECSSON
        LSECSSON: u1,
        /// LSECSSD
        LSECSSD: u1,
        reserved8: u1 = 0,
        /// RTC clock source selection
        RTCSEL: u2,
        reserved15: u5 = 0,
        /// RTC clock enable
        RTCEN: u1,
        /// Backup domain software reset
        BDRST: u1,
        reserved24: u7 = 0,
        /// Low speed clock output enable
        LSCOEN: u1,
        /// Low speed clock output selection
        LSCOSEL: u1,
        padding: u6 = 0,
    }),
    /// CSR
    /// offset: 0x94
    CSR: mmio.Mmio(packed struct(u32) {
        /// LSI oscillator enable
        LSION: u1,
        /// LSI oscillator ready
        LSIRDY: u1,
        reserved8: u6 = 0,
        /// SI range after Standby mode
        MSISRANGE: u4,
        reserved23: u11 = 0,
        /// Remove reset flag
        RMVF: u1,
        /// Firewall reset flag
        FIREWALLRSTF: u1,
        /// Option byte loader reset flag
        OBLRSTF: u1,
        /// Pin reset flag
        PINRSTF: u1,
        /// BOR flag
        BORRSTF: u1,
        /// Software reset flag
        SFTRSTF: u1,
        /// Independent window watchdog reset flag
        IWDGRSTF: u1,
        /// Window watchdog reset flag
        WWDGRSTF: u1,
        /// Low-power reset flag
        LPWRSTF: u1,
    }),
};
