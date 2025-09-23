const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Power control
pub const PWR = extern struct {
    /// Power control register 1
    /// offset: 0x00
    CR1: mmio.Mmio(packed struct(u32) {
        /// Low-power mode selection
        LPMS: u3,
        reserved8: u5 = 0,
        /// Disable backup domain write protection
        DBP: u1,
        /// Voltage scaling range selection
        VOS: u2,
        reserved14: u3 = 0,
        /// Low-power run
        LPR: u1,
        padding: u17 = 0,
    }),
    /// Power control register 2
    /// offset: 0x04
    CR2: mmio.Mmio(packed struct(u32) {
        /// Power voltage detector enable
        PVDE: u1,
        /// Power voltage detector level selection
        PLS: u3,
        /// Peripheral voltage monitoring 1 enable: VDDUSB vs. 1.2V
        PVME1: u1,
        /// Peripheral voltage monitoring 2 enable: VDDIO2 vs. 0.9V
        PVME2: u1,
        /// Peripheral voltage monitoring 3 enable: VDDA vs. 1.62V
        PVME3: u1,
        /// Peripheral voltage monitoring 4 enable: VDDA vs. 2.2V
        PVME4: u1,
        reserved9: u1 = 0,
        /// VDDIO2 Independent I/Os supply valid
        IOSV: u1,
        /// VDDUSB USB supply valid
        USV: u1,
        padding: u21 = 0,
    }),
    /// Power control register 3
    /// offset: 0x08
    CR3: mmio.Mmio(packed struct(u32) {
        /// Enable Wakeup pin WKUP1
        EWUP1: u1,
        /// Enable Wakeup pin WKUP2
        EWUP2: u1,
        /// Enable Wakeup pin WKUP3
        EWUP3: u1,
        /// Enable Wakeup pin WKUP4
        EWUP4: u1,
        /// Enable Wakeup pin WKUP5
        EWUP5: u1,
        reserved8: u3 = 0,
        /// SRAM2 retention in Standby mode
        RRS: u1,
        reserved10: u1 = 0,
        /// Apply pull-up and pull-down configuration
        APC: u1,
        reserved15: u4 = 0,
        /// Enable internal wakeup line
        EWF: u1,
        padding: u16 = 0,
    }),
    /// Power control register 4
    /// offset: 0x0c
    CR4: mmio.Mmio(packed struct(u32) {
        /// Wakeup pin WKUP1 polarity
        WP1: u1,
        /// Wakeup pin WKUP2 polarity
        WP2: u1,
        /// Wakeup pin WKUP3 polarity
        WP3: u1,
        /// Wakeup pin WKUP4 polarity
        WP4: u1,
        /// Wakeup pin WKUP5 polarity
        WP5: u1,
        reserved8: u3 = 0,
        /// VBAT battery charging enable
        VBE: u1,
        /// VBAT battery charging resistor selection
        VBRS: u1,
        padding: u22 = 0,
    }),
    /// Power status register 1
    /// offset: 0x10
    SR1: mmio.Mmio(packed struct(u32) {
        /// Wakeup flag 1
        WUF1: u1,
        /// Wakeup flag 2
        WUF2: u1,
        /// Wakeup flag 3
        WUF3: u1,
        /// Wakeup flag 4
        WUF4: u1,
        /// Wakeup flag 5
        WUF5: u1,
        reserved8: u3 = 0,
        /// Standby flag
        SBF: u1,
        reserved15: u6 = 0,
        /// Wakeup flag internal
        WUFI: u1,
        padding: u16 = 0,
    }),
    /// Power status register 2
    /// offset: 0x14
    SR2: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// Low-power regulator started
        REGLPS: u1,
        /// Low-power regulator flag
        REGLPF: u1,
        /// Voltage scaling flag
        VOSF: u1,
        /// Power voltage detector output
        PVDO: u1,
        /// Peripheral voltage monitoring output: VDDUSB vs. 1.2 V
        PVMO1: u1,
        /// Peripheral voltage monitoring output: VDDIO2 vs. 0.9 V
        PVMO2: u1,
        /// Peripheral voltage monitoring output: VDDA vs. 1.62 V
        PVMO3: u1,
        /// Peripheral voltage monitoring output: VDDA vs. 2.2 V
        PVMO4: u1,
        padding: u16 = 0,
    }),
    /// Power status clear register
    /// offset: 0x18
    SCR: mmio.Mmio(packed struct(u32) {
        /// Clear wakeup flag 1
        CWUF1: u1,
        /// Clear wakeup flag 2
        CWUF2: u1,
        /// Clear wakeup flag 3
        CWUF3: u1,
        /// Clear wakeup flag 4
        CWUF4: u1,
        /// Clear wakeup flag 5
        CWUF5: u1,
        reserved8: u3 = 0,
        /// Clear standby flag
        CSBF: u1,
        padding: u23 = 0,
    }),
    /// offset: 0x1c
    reserved28: [4]u8,
    /// Power Port A pull-up control register
    /// offset: 0x20
    PUCRA: mmio.Mmio(packed struct(u32) {
        /// Port A pull-up bit y (y=0..15)
        PU0: u1,
        /// Port A pull-up bit y (y=0..15)
        PU1: u1,
        /// Port A pull-up bit y (y=0..15)
        PU2: u1,
        /// Port A pull-up bit y (y=0..15)
        PU3: u1,
        /// Port A pull-up bit y (y=0..15)
        PU4: u1,
        /// Port A pull-up bit y (y=0..15)
        PU5: u1,
        /// Port A pull-up bit y (y=0..15)
        PU6: u1,
        /// Port A pull-up bit y (y=0..15)
        PU7: u1,
        /// Port A pull-up bit y (y=0..15)
        PU8: u1,
        /// Port A pull-up bit y (y=0..15)
        PU9: u1,
        /// Port A pull-up bit y (y=0..15)
        PU10: u1,
        /// Port A pull-up bit y (y=0..15)
        PU11: u1,
        /// Port A pull-up bit y (y=0..15)
        PU12: u1,
        /// Port A pull-up bit y (y=0..15)
        PU13: u1,
        /// Port A pull-up bit y (y=0..15)
        PU14: u1,
        /// Port A pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port A pull-down control register
    /// offset: 0x24
    PDCRA: mmio.Mmio(packed struct(u32) {
        /// Port A pull-down bit y (y=0..15)
        PD0: u1,
        /// Port A pull-down bit y (y=0..15)
        PD1: u1,
        /// Port A pull-down bit y (y=0..15)
        PD2: u1,
        /// Port A pull-down bit y (y=0..15)
        PD3: u1,
        /// Port A pull-down bit y (y=0..15)
        PD4: u1,
        /// Port A pull-down bit y (y=0..15)
        PD5: u1,
        /// Port A pull-down bit y (y=0..15)
        PD6: u1,
        /// Port A pull-down bit y (y=0..15)
        PD7: u1,
        /// Port A pull-down bit y (y=0..15)
        PD8: u1,
        /// Port A pull-down bit y (y=0..15)
        PD9: u1,
        /// Port A pull-down bit y (y=0..15)
        PD10: u1,
        /// Port A pull-down bit y (y=0..15)
        PD11: u1,
        /// Port A pull-down bit y (y=0..15)
        PD12: u1,
        /// Port A pull-down bit y (y=0..15)
        PD13: u1,
        /// Port A pull-down bit y (y=0..15)
        PD14: u1,
        /// Port A pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port B pull-up control register
    /// offset: 0x28
    PUCRB: mmio.Mmio(packed struct(u32) {
        /// Port B pull-up bit y (y=0..15)
        PU0: u1,
        /// Port B pull-up bit y (y=0..15)
        PU1: u1,
        /// Port B pull-up bit y (y=0..15)
        PU2: u1,
        /// Port B pull-up bit y (y=0..15)
        PU3: u1,
        /// Port B pull-up bit y (y=0..15)
        PU4: u1,
        /// Port B pull-up bit y (y=0..15)
        PU5: u1,
        /// Port B pull-up bit y (y=0..15)
        PU6: u1,
        /// Port B pull-up bit y (y=0..15)
        PU7: u1,
        /// Port B pull-up bit y (y=0..15)
        PU8: u1,
        /// Port B pull-up bit y (y=0..15)
        PU9: u1,
        /// Port B pull-up bit y (y=0..15)
        PU10: u1,
        /// Port B pull-up bit y (y=0..15)
        PU11: u1,
        /// Port B pull-up bit y (y=0..15)
        PU12: u1,
        /// Port B pull-up bit y (y=0..15)
        PU13: u1,
        /// Port B pull-up bit y (y=0..15)
        PU14: u1,
        /// Port B pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port B pull-down control register
    /// offset: 0x2c
    PDCRB: mmio.Mmio(packed struct(u32) {
        /// Port B pull-down bit y (y=0..15)
        PD0: u1,
        /// Port B pull-down bit y (y=0..15)
        PD1: u1,
        /// Port B pull-down bit y (y=0..15)
        PD2: u1,
        /// Port B pull-down bit y (y=0..15)
        PD3: u1,
        /// Port B pull-down bit y (y=0..15)
        PD4: u1,
        /// Port B pull-down bit y (y=0..15)
        PD5: u1,
        /// Port B pull-down bit y (y=0..15)
        PD6: u1,
        /// Port B pull-down bit y (y=0..15)
        PD7: u1,
        /// Port B pull-down bit y (y=0..15)
        PD8: u1,
        /// Port B pull-down bit y (y=0..15)
        PD9: u1,
        /// Port B pull-down bit y (y=0..15)
        PD10: u1,
        /// Port B pull-down bit y (y=0..15)
        PD11: u1,
        /// Port B pull-down bit y (y=0..15)
        PD12: u1,
        /// Port B pull-down bit y (y=0..15)
        PD13: u1,
        /// Port B pull-down bit y (y=0..15)
        PD14: u1,
        /// Port B pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port C pull-up control register
    /// offset: 0x30
    PUCRC: mmio.Mmio(packed struct(u32) {
        /// Port C pull-up bit y (y=0..15)
        PU0: u1,
        /// Port C pull-up bit y (y=0..15)
        PU1: u1,
        /// Port C pull-up bit y (y=0..15)
        PU2: u1,
        /// Port C pull-up bit y (y=0..15)
        PU3: u1,
        /// Port C pull-up bit y (y=0..15)
        PU4: u1,
        /// Port C pull-up bit y (y=0..15)
        PU5: u1,
        /// Port C pull-up bit y (y=0..15)
        PU6: u1,
        /// Port C pull-up bit y (y=0..15)
        PU7: u1,
        /// Port C pull-up bit y (y=0..15)
        PU8: u1,
        /// Port C pull-up bit y (y=0..15)
        PU9: u1,
        /// Port C pull-up bit y (y=0..15)
        PU10: u1,
        /// Port C pull-up bit y (y=0..15)
        PU11: u1,
        /// Port C pull-up bit y (y=0..15)
        PU12: u1,
        /// Port C pull-up bit y (y=0..15)
        PU13: u1,
        /// Port C pull-up bit y (y=0..15)
        PU14: u1,
        /// Port C pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port C pull-down control register
    /// offset: 0x34
    PDCRC: mmio.Mmio(packed struct(u32) {
        /// Port C pull-down bit y (y=0..15)
        PD0: u1,
        /// Port C pull-down bit y (y=0..15)
        PD1: u1,
        /// Port C pull-down bit y (y=0..15)
        PD2: u1,
        /// Port C pull-down bit y (y=0..15)
        PD3: u1,
        /// Port C pull-down bit y (y=0..15)
        PD4: u1,
        /// Port C pull-down bit y (y=0..15)
        PD5: u1,
        /// Port C pull-down bit y (y=0..15)
        PD6: u1,
        /// Port C pull-down bit y (y=0..15)
        PD7: u1,
        /// Port C pull-down bit y (y=0..15)
        PD8: u1,
        /// Port C pull-down bit y (y=0..15)
        PD9: u1,
        /// Port C pull-down bit y (y=0..15)
        PD10: u1,
        /// Port C pull-down bit y (y=0..15)
        PD11: u1,
        /// Port C pull-down bit y (y=0..15)
        PD12: u1,
        /// Port C pull-down bit y (y=0..15)
        PD13: u1,
        /// Port C pull-down bit y (y=0..15)
        PD14: u1,
        /// Port C pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port D pull-up control register
    /// offset: 0x38
    PUCRD: mmio.Mmio(packed struct(u32) {
        /// Port D pull-up bit y (y=0..15)
        PU0: u1,
        /// Port D pull-up bit y (y=0..15)
        PU1: u1,
        /// Port D pull-up bit y (y=0..15)
        PU2: u1,
        /// Port D pull-up bit y (y=0..15)
        PU3: u1,
        /// Port D pull-up bit y (y=0..15)
        PU4: u1,
        /// Port D pull-up bit y (y=0..15)
        PU5: u1,
        /// Port D pull-up bit y (y=0..15)
        PU6: u1,
        /// Port D pull-up bit y (y=0..15)
        PU7: u1,
        /// Port D pull-up bit y (y=0..15)
        PU8: u1,
        /// Port D pull-up bit y (y=0..15)
        PU9: u1,
        /// Port D pull-up bit y (y=0..15)
        PU10: u1,
        /// Port D pull-up bit y (y=0..15)
        PU11: u1,
        /// Port D pull-up bit y (y=0..15)
        PU12: u1,
        /// Port D pull-up bit y (y=0..15)
        PU13: u1,
        /// Port D pull-up bit y (y=0..15)
        PU14: u1,
        /// Port D pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port D pull-down control register
    /// offset: 0x3c
    PDCRD: mmio.Mmio(packed struct(u32) {
        /// Port D pull-down bit y (y=0..15)
        PD0: u1,
        /// Port D pull-down bit y (y=0..15)
        PD1: u1,
        /// Port D pull-down bit y (y=0..15)
        PD2: u1,
        /// Port D pull-down bit y (y=0..15)
        PD3: u1,
        /// Port D pull-down bit y (y=0..15)
        PD4: u1,
        /// Port D pull-down bit y (y=0..15)
        PD5: u1,
        /// Port D pull-down bit y (y=0..15)
        PD6: u1,
        /// Port D pull-down bit y (y=0..15)
        PD7: u1,
        /// Port D pull-down bit y (y=0..15)
        PD8: u1,
        /// Port D pull-down bit y (y=0..15)
        PD9: u1,
        /// Port D pull-down bit y (y=0..15)
        PD10: u1,
        /// Port D pull-down bit y (y=0..15)
        PD11: u1,
        /// Port D pull-down bit y (y=0..15)
        PD12: u1,
        /// Port D pull-down bit y (y=0..15)
        PD13: u1,
        /// Port D pull-down bit y (y=0..15)
        PD14: u1,
        /// Port D pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port E pull-up control register
    /// offset: 0x40
    PUCRE: mmio.Mmio(packed struct(u32) {
        /// Port E pull-up bit y (y=0..15)
        PU0: u1,
        /// Port E pull-up bit y (y=0..15)
        PU1: u1,
        /// Port E pull-up bit y (y=0..15)
        PU2: u1,
        /// Port E pull-up bit y (y=0..15)
        PU3: u1,
        /// Port E pull-up bit y (y=0..15)
        PU4: u1,
        /// Port E pull-up bit y (y=0..15)
        PU5: u1,
        /// Port E pull-up bit y (y=0..15)
        PU6: u1,
        /// Port E pull-up bit y (y=0..15)
        PU7: u1,
        /// Port E pull-up bit y (y=0..15)
        PU8: u1,
        /// Port E pull-up bit y (y=0..15)
        PU9: u1,
        /// Port E pull-up bit y (y=0..15)
        PU10: u1,
        /// Port E pull-up bit y (y=0..15)
        PU11: u1,
        /// Port E pull-up bit y (y=0..15)
        PU12: u1,
        /// Port E pull-up bit y (y=0..15)
        PU13: u1,
        /// Port E pull-up bit y (y=0..15)
        PU14: u1,
        /// Port E pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port E pull-down control register
    /// offset: 0x44
    PDCRE: mmio.Mmio(packed struct(u32) {
        /// Port E pull-down bit y (y=0..15)
        PD0: u1,
        /// Port E pull-down bit y (y=0..15)
        PD1: u1,
        /// Port E pull-down bit y (y=0..15)
        PD2: u1,
        /// Port E pull-down bit y (y=0..15)
        PD3: u1,
        /// Port E pull-down bit y (y=0..15)
        PD4: u1,
        /// Port E pull-down bit y (y=0..15)
        PD5: u1,
        /// Port E pull-down bit y (y=0..15)
        PD6: u1,
        /// Port E pull-down bit y (y=0..15)
        PD7: u1,
        /// Port E pull-down bit y (y=0..15)
        PD8: u1,
        /// Port E pull-down bit y (y=0..15)
        PD9: u1,
        /// Port E pull-down bit y (y=0..15)
        PD10: u1,
        /// Port E pull-down bit y (y=0..15)
        PD11: u1,
        /// Port E pull-down bit y (y=0..15)
        PD12: u1,
        /// Port E pull-down bit y (y=0..15)
        PD13: u1,
        /// Port E pull-down bit y (y=0..15)
        PD14: u1,
        /// Port E pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port F pull-up control register
    /// offset: 0x48
    PUCRF: mmio.Mmio(packed struct(u32) {
        /// Port F pull-up bit y (y=0..15)
        PU0: u1,
        /// Port F pull-up bit y (y=0..15)
        PU1: u1,
        /// Port F pull-up bit y (y=0..15)
        PU2: u1,
        /// Port F pull-up bit y (y=0..15)
        PU3: u1,
        /// Port F pull-up bit y (y=0..15)
        PU4: u1,
        /// Port F pull-up bit y (y=0..15)
        PU5: u1,
        /// Port F pull-up bit y (y=0..15)
        PU6: u1,
        /// Port F pull-up bit y (y=0..15)
        PU7: u1,
        /// Port F pull-up bit y (y=0..15)
        PU8: u1,
        /// Port F pull-up bit y (y=0..15)
        PU9: u1,
        /// Port F pull-up bit y (y=0..15)
        PU10: u1,
        /// Port F pull-up bit y (y=0..15)
        PU11: u1,
        /// Port F pull-up bit y (y=0..15)
        PU12: u1,
        /// Port F pull-up bit y (y=0..15)
        PU13: u1,
        /// Port F pull-up bit y (y=0..15)
        PU14: u1,
        /// Port F pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port F pull-down control register
    /// offset: 0x4c
    PDCRF: mmio.Mmio(packed struct(u32) {
        /// Port F pull-down bit y (y=0..15)
        PD0: u1,
        /// Port F pull-down bit y (y=0..15)
        PD1: u1,
        /// Port F pull-down bit y (y=0..15)
        PD2: u1,
        /// Port F pull-down bit y (y=0..15)
        PD3: u1,
        /// Port F pull-down bit y (y=0..15)
        PD4: u1,
        /// Port F pull-down bit y (y=0..15)
        PD5: u1,
        /// Port F pull-down bit y (y=0..15)
        PD6: u1,
        /// Port F pull-down bit y (y=0..15)
        PD7: u1,
        /// Port F pull-down bit y (y=0..15)
        PD8: u1,
        /// Port F pull-down bit y (y=0..15)
        PD9: u1,
        /// Port F pull-down bit y (y=0..15)
        PD10: u1,
        /// Port F pull-down bit y (y=0..15)
        PD11: u1,
        /// Port F pull-down bit y (y=0..15)
        PD12: u1,
        /// Port F pull-down bit y (y=0..15)
        PD13: u1,
        /// Port F pull-down bit y (y=0..15)
        PD14: u1,
        /// Port F pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port G pull-up control register
    /// offset: 0x50
    PUCRG: mmio.Mmio(packed struct(u32) {
        /// Port G pull-up bit y (y=0..15)
        PU0: u1,
        /// Port G pull-up bit y (y=0..15)
        PU1: u1,
        /// Port G pull-up bit y (y=0..15)
        PU2: u1,
        /// Port G pull-up bit y (y=0..15)
        PU3: u1,
        /// Port G pull-up bit y (y=0..15)
        PU4: u1,
        /// Port G pull-up bit y (y=0..15)
        PU5: u1,
        /// Port G pull-up bit y (y=0..15)
        PU6: u1,
        /// Port G pull-up bit y (y=0..15)
        PU7: u1,
        /// Port G pull-up bit y (y=0..15)
        PU8: u1,
        /// Port G pull-up bit y (y=0..15)
        PU9: u1,
        /// Port G pull-up bit y (y=0..15)
        PU10: u1,
        /// Port G pull-up bit y (y=0..15)
        PU11: u1,
        /// Port G pull-up bit y (y=0..15)
        PU12: u1,
        /// Port G pull-up bit y (y=0..15)
        PU13: u1,
        /// Port G pull-up bit y (y=0..15)
        PU14: u1,
        /// Port G pull-up bit y (y=0..15)
        PU15: u1,
        padding: u16 = 0,
    }),
    /// Power Port G pull-down control register
    /// offset: 0x54
    PDCRG: mmio.Mmio(packed struct(u32) {
        /// Port G pull-down bit y (y=0..15)
        PD0: u1,
        /// Port G pull-down bit y (y=0..15)
        PD1: u1,
        /// Port G pull-down bit y (y=0..15)
        PD2: u1,
        /// Port G pull-down bit y (y=0..15)
        PD3: u1,
        /// Port G pull-down bit y (y=0..15)
        PD4: u1,
        /// Port G pull-down bit y (y=0..15)
        PD5: u1,
        /// Port G pull-down bit y (y=0..15)
        PD6: u1,
        /// Port G pull-down bit y (y=0..15)
        PD7: u1,
        /// Port G pull-down bit y (y=0..15)
        PD8: u1,
        /// Port G pull-down bit y (y=0..15)
        PD9: u1,
        /// Port G pull-down bit y (y=0..15)
        PD10: u1,
        /// Port G pull-down bit y (y=0..15)
        PD11: u1,
        /// Port G pull-down bit y (y=0..15)
        PD12: u1,
        /// Port G pull-down bit y (y=0..15)
        PD13: u1,
        /// Port G pull-down bit y (y=0..15)
        PD14: u1,
        /// Port G pull-down bit y (y=0..15)
        PD15: u1,
        padding: u16 = 0,
    }),
    /// Power Port H pull-up control register
    /// offset: 0x58
    PUCRH: mmio.Mmio(packed struct(u32) {
        /// Port H pull-up bit y (y=0..1)
        PU0: u1,
        /// Port H pull-up bit y (y=0..1)
        PU1: u1,
        padding: u30 = 0,
    }),
    /// Power Port H pull-down control register
    /// offset: 0x5c
    PDCRH: mmio.Mmio(packed struct(u32) {
        /// Port H pull-down bit y (y=0..1)
        PD0: u1,
        /// Port H pull-down bit y (y=0..1)
        PD1: u1,
        padding: u30 = 0,
    }),
};
