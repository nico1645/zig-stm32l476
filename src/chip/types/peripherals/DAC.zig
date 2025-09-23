const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Digital-to-analog converter
pub const DAC = extern struct {
    /// control register
    /// offset: 0x00
    CR: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 enable
        EN1: u1,
        reserved2: u1 = 0,
        /// DAC channel1 trigger enable
        TEN1: u1,
        /// DAC channel1 trigger selection
        TSEL1: u3,
        /// DAC channel1 noise/triangle wave generation enable
        WAVE1: u2,
        /// DAC channel1 mask/amplitude selector
        MAMP1: u4,
        /// DAC channel1 DMA enable
        DMAEN1: u1,
        /// DAC channel1 DMA Underrun Interrupt enable
        DMAUDRIE1: u1,
        /// DAC Channel 1 calibration enable
        CEN1: u1,
        reserved16: u1 = 0,
        /// DAC channel2 enable
        EN2: u1,
        reserved18: u1 = 0,
        /// DAC channel2 trigger enable
        TEN2: u1,
        /// DAC channel2 trigger selection
        TSEL2: u3,
        /// DAC channel2 noise/triangle wave generation enable
        WAVE2: u2,
        /// DAC channel2 mask/amplitude selector
        MAMP2: u4,
        /// DAC channel2 DMA enable
        DMAEN2: u1,
        /// DAC channel2 DMA underrun interrupt enable
        DMAUDRIE2: u1,
        /// DAC Channel 2 calibration enable
        CEN2: u1,
        padding: u1 = 0,
    }),
    /// software trigger register
    /// offset: 0x04
    SWTRIGR: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 software trigger
        SWTRIG1: u1,
        /// DAC channel2 software trigger
        SWTRIG2: u1,
        padding: u30 = 0,
    }),
    /// channel1 12-bit right-aligned data holding register
    /// offset: 0x08
    DHR12R1: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 12-bit right-aligned data
        DACC1DHR: u12,
        padding: u20 = 0,
    }),
    /// channel1 12-bit left-aligned data holding register
    /// offset: 0x0c
    DHR12L1: mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// DAC channel1 12-bit left-aligned data
        DACC1DHR: u12,
        padding: u16 = 0,
    }),
    /// channel1 8-bit right-aligned data holding register
    /// offset: 0x10
    DHR8R1: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 8-bit right-aligned data
        DACC1DHR: u8,
        padding: u24 = 0,
    }),
    /// channel2 12-bit right aligned data holding register
    /// offset: 0x14
    DHR12R2: mmio.Mmio(packed struct(u32) {
        /// DAC channel2 12-bit right-aligned data
        DACC2DHR: u12,
        padding: u20 = 0,
    }),
    /// channel2 12-bit left aligned data holding register
    /// offset: 0x18
    DHR12L2: mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// DAC channel2 12-bit left-aligned data
        DACC2DHR: u12,
        padding: u16 = 0,
    }),
    /// channel2 8-bit right-aligned data holding register
    /// offset: 0x1c
    DHR8R2: mmio.Mmio(packed struct(u32) {
        /// DAC channel2 8-bit right-aligned data
        DACC2DHR: u8,
        padding: u24 = 0,
    }),
    /// Dual DAC 12-bit right-aligned data holding register
    /// offset: 0x20
    DHR12RD: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 12-bit right-aligned data
        DACC1DHR: u12,
        reserved16: u4 = 0,
        /// DAC channel2 12-bit right-aligned data
        DACC2DHR: u12,
        padding: u4 = 0,
    }),
    /// DUAL DAC 12-bit left aligned data holding register
    /// offset: 0x24
    DHR12LD: mmio.Mmio(packed struct(u32) {
        reserved4: u4 = 0,
        /// DAC channel1 12-bit left-aligned data
        DACC1DHR: u12,
        reserved20: u4 = 0,
        /// DAC channel2 12-bit left-aligned data
        DACC2DHR: u12,
    }),
    /// DUAL DAC 8-bit right aligned data holding register
    /// offset: 0x28
    DHR8RD: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 8-bit right-aligned data
        DACC1DHR: u8,
        /// DAC channel2 8-bit right-aligned data
        DACC2DHR: u8,
        padding: u16 = 0,
    }),
    /// channel1 data output register
    /// offset: 0x2c
    DOR1: mmio.Mmio(packed struct(u32) {
        /// DAC channel1 data output
        DACC1DOR: u12,
        padding: u20 = 0,
    }),
    /// channel2 data output register
    /// offset: 0x30
    DOR2: mmio.Mmio(packed struct(u32) {
        /// DAC channel2 data output
        DACC2DOR: u12,
        padding: u20 = 0,
    }),
    /// status register
    /// offset: 0x34
    SR: mmio.Mmio(packed struct(u32) {
        reserved13: u13 = 0,
        /// DAC channel1 DMA underrun flag
        DMAUDR1: u1,
        /// DAC Channel 1 calibration offset status
        CAL_FLAG1: u1,
        /// DAC Channel 1 busy writing sample time flag
        BWST1: u1,
        reserved29: u13 = 0,
        /// DAC channel2 DMA underrun flag
        DMAUDR2: u1,
        /// DAC Channel 2 calibration offset status
        CAL_FLAG2: u1,
        /// DAC Channel 2 busy writing sample time flag
        BWST2: u1,
    }),
    /// calibration control register
    /// offset: 0x38
    CCR: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 1 offset trimming value
        OTRIM1: u5,
        reserved16: u11 = 0,
        /// DAC Channel 2 offset trimming value
        OTRIM2: u5,
        padding: u11 = 0,
    }),
    /// mode control register
    /// offset: 0x3c
    MCR: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 1 mode
        MODE1: u3,
        reserved16: u13 = 0,
        /// DAC Channel 2 mode
        MODE2: u3,
        padding: u13 = 0,
    }),
    /// Sample and Hold sample time register 1
    /// offset: 0x40
    SHSR1: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 1 sample Time
        TSAMPLE1: u10,
        padding: u22 = 0,
    }),
    /// Sample and Hold sample time register 2
    /// offset: 0x44
    SHSR2: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 2 sample Time
        TSAMPLE2: u10,
        padding: u22 = 0,
    }),
    /// Sample and Hold hold time register
    /// offset: 0x48
    SHHR: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 1 hold Time
        THOLD1: u10,
        reserved16: u6 = 0,
        /// DAC Channel 2 hold time
        THOLD2: u10,
        padding: u6 = 0,
    }),
    /// Sample and Hold refresh time register
    /// offset: 0x4c
    SHRR: mmio.Mmio(packed struct(u32) {
        /// DAC Channel 1 refresh Time
        TREFRESH1: u8,
        reserved16: u8 = 0,
        /// DAC Channel 2 refresh Time
        TREFRESH2: u8,
        padding: u8 = 0,
    }),
};
