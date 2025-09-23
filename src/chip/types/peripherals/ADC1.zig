const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Analog-to-Digital Converter
pub const ADC1 = extern struct {
    /// interrupt and status register
    /// offset: 0x00
    ISR: mmio.Mmio(packed struct(u32) {
        /// ADRDY
        ADRDY: u1,
        /// EOSMP
        EOSMP: u1,
        /// EOC
        EOC: u1,
        /// EOS
        EOS: u1,
        /// OVR
        OVR: u1,
        /// JEOC
        JEOC: u1,
        /// JEOS
        JEOS: u1,
        /// AWD1
        AWD1: u1,
        /// AWD2
        AWD2: u1,
        /// AWD3
        AWD3: u1,
        /// JQOVF
        JQOVF: u1,
        padding: u21 = 0,
    }),
    /// interrupt enable register
    /// offset: 0x04
    IER: mmio.Mmio(packed struct(u32) {
        /// ADRDYIE
        ADRDYIE: u1,
        /// EOSMPIE
        EOSMPIE: u1,
        /// EOCIE
        EOCIE: u1,
        /// EOSIE
        EOSIE: u1,
        /// OVRIE
        OVRIE: u1,
        /// JEOCIE
        JEOCIE: u1,
        /// JEOSIE
        JEOSIE: u1,
        /// AWD1IE
        AWD1IE: u1,
        /// AWD2IE
        AWD2IE: u1,
        /// AWD3IE
        AWD3IE: u1,
        /// JQOVFIE
        JQOVFIE: u1,
        padding: u21 = 0,
    }),
    /// control register
    /// offset: 0x08
    CR: mmio.Mmio(packed struct(u32) {
        /// ADEN
        ADEN: u1,
        /// ADDIS
        ADDIS: u1,
        /// ADSTART
        ADSTART: u1,
        /// JADSTART
        JADSTART: u1,
        /// ADSTP
        ADSTP: u1,
        /// JADSTP
        JADSTP: u1,
        reserved28: u22 = 0,
        /// ADVREGEN
        ADVREGEN: u1,
        /// DEEPPWD
        DEEPPWD: u1,
        /// ADCALDIF
        ADCALDIF: u1,
        /// ADCAL
        ADCAL: u1,
    }),
    /// configuration register
    /// offset: 0x0c
    CFGR: mmio.Mmio(packed struct(u32) {
        /// DMAEN
        DMAEN: u1,
        /// DMACFG
        DMACFG: u1,
        /// DFSDMCFG
        DFSDMCFG: u1,
        /// RES
        RES: u2,
        /// ALIGN
        ALIGN: u1,
        /// EXTSEL
        EXTSEL: u4,
        /// EXTEN
        EXTEN: u2,
        /// OVRMOD
        OVRMOD: u1,
        /// CONT
        CONT: u1,
        /// AUTDLY
        AUTDLY: u1,
        reserved16: u1 = 0,
        /// DISCEN
        DISCEN: u1,
        /// DISCNUM
        DISCNUM: u3,
        /// JDISCEN
        JDISCEN: u1,
        /// JQM
        JQM: u1,
        /// AWD1SGL
        AWD1SGL: u1,
        /// AWD1EN
        AWD1EN: u1,
        /// JAWD1EN
        JAWD1EN: u1,
        /// JAUTO
        JAUTO: u1,
        /// AWDCH1CH
        AWDCH1CH: u5,
        /// Injected Queue disable
        JQDIS: u1,
    }),
    /// configuration register
    /// offset: 0x10
    CFGR2: mmio.Mmio(packed struct(u32) {
        /// DMAEN
        ROVSE: u1,
        /// DMACFG
        JOVSE: u1,
        /// RES
        OVSR: u3,
        /// ALIGN
        OVSS: u4,
        /// Triggered Regular Oversampling
        TROVS: u1,
        /// EXTEN
        ROVSM: u1,
        padding: u21 = 0,
    }),
    /// sample time register 1
    /// offset: 0x14
    SMPR1: mmio.Mmio(packed struct(u32) {
        /// SMP0
        SMP0: u3,
        /// SMP1
        SMP1: u3,
        /// SMP2
        SMP2: u3,
        /// SMP3
        SMP3: u3,
        /// SMP4
        SMP4: u3,
        /// SMP5
        SMP5: u3,
        /// SMP6
        SMP6: u3,
        /// SMP7
        SMP7: u3,
        /// SMP8
        SMP8: u3,
        /// SMP9
        SMP9: u3,
        reserved31: u1 = 0,
        /// Addition of one clock cycle to the sampling time
        SMPPLUS: u1,
    }),
    /// sample time register 2
    /// offset: 0x18
    SMPR2: mmio.Mmio(packed struct(u32) {
        /// SMP10
        SMP10: u3,
        /// SMP11
        SMP11: u3,
        /// SMP12
        SMP12: u3,
        /// SMP13
        SMP13: u3,
        /// SMP14
        SMP14: u3,
        /// SMP15
        SMP15: u3,
        /// SMP16
        SMP16: u3,
        /// SMP17
        SMP17: u3,
        /// SMP18
        SMP18: u3,
        padding: u5 = 0,
    }),
    /// offset: 0x1c
    reserved28: [4]u8,
    /// watchdog threshold register 1
    /// offset: 0x20
    TR1: mmio.Mmio(packed struct(u32) {
        /// LT1
        LT1: u12,
        reserved16: u4 = 0,
        /// HT1
        HT1: u12,
        padding: u4 = 0,
    }),
    /// watchdog threshold register
    /// offset: 0x24
    TR2: mmio.Mmio(packed struct(u32) {
        /// LT2
        LT2: u8,
        reserved16: u8 = 0,
        /// HT2
        HT2: u8,
        padding: u8 = 0,
    }),
    /// watchdog threshold register 3
    /// offset: 0x28
    TR3: mmio.Mmio(packed struct(u32) {
        /// LT3
        LT3: u8,
        reserved16: u8 = 0,
        /// HT3
        HT3: u8,
        padding: u8 = 0,
    }),
    /// offset: 0x2c
    reserved44: [4]u8,
    /// regular sequence register 1
    /// offset: 0x30
    SQR1: mmio.Mmio(packed struct(u32) {
        /// Regular channel sequence length
        L: u4,
        reserved6: u2 = 0,
        /// SQ1
        SQ1: u5,
        reserved12: u1 = 0,
        /// SQ2
        SQ2: u5,
        reserved18: u1 = 0,
        /// SQ3
        SQ3: u5,
        reserved24: u1 = 0,
        /// SQ4
        SQ4: u5,
        padding: u3 = 0,
    }),
    /// regular sequence register 2
    /// offset: 0x34
    SQR2: mmio.Mmio(packed struct(u32) {
        /// SQ5
        SQ5: u5,
        reserved6: u1 = 0,
        /// SQ6
        SQ6: u5,
        reserved12: u1 = 0,
        /// SQ7
        SQ7: u5,
        reserved18: u1 = 0,
        /// SQ8
        SQ8: u5,
        reserved24: u1 = 0,
        /// SQ9
        SQ9: u5,
        padding: u3 = 0,
    }),
    /// regular sequence register 3
    /// offset: 0x38
    SQR3: mmio.Mmio(packed struct(u32) {
        /// SQ10
        SQ10: u5,
        reserved6: u1 = 0,
        /// SQ11
        SQ11: u5,
        reserved12: u1 = 0,
        /// SQ12
        SQ12: u5,
        reserved18: u1 = 0,
        /// SQ13
        SQ13: u5,
        reserved24: u1 = 0,
        /// SQ14
        SQ14: u5,
        padding: u3 = 0,
    }),
    /// regular sequence register 4
    /// offset: 0x3c
    SQR4: mmio.Mmio(packed struct(u32) {
        /// SQ15
        SQ15: u5,
        reserved6: u1 = 0,
        /// SQ16
        SQ16: u5,
        padding: u21 = 0,
    }),
    /// regular Data Register
    /// offset: 0x40
    DR: mmio.Mmio(packed struct(u32) {
        /// Regular Data converted
        RDATA: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x44
    reserved68: [8]u8,
    /// injected sequence register
    /// offset: 0x4c
    JSQR: mmio.Mmio(packed struct(u32) {
        /// JL
        JL: u2,
        /// JEXTSEL
        JEXTSEL: u4,
        /// JEXTEN
        JEXTEN: u2,
        /// JSQ1
        JSQ1: u5,
        reserved14: u1 = 0,
        /// JSQ2
        JSQ2: u5,
        reserved20: u1 = 0,
        /// JSQ3
        JSQ3: u5,
        reserved26: u1 = 0,
        /// JSQ4
        JSQ4: u5,
        padding: u1 = 0,
    }),
    /// offset: 0x50
    reserved80: [16]u8,
    /// offset register 1
    /// offset: 0x60
    OFR1: mmio.Mmio(packed struct(u32) {
        /// OFFSET1
        OFFSET1: u12,
        reserved26: u14 = 0,
        /// OFFSET1_CH
        OFFSET1_CH: u5,
        /// OFFSET1_EN
        OFFSET1_EN: u1,
    }),
    /// offset register 2
    /// offset: 0x64
    OFR2: mmio.Mmio(packed struct(u32) {
        /// OFFSET2
        OFFSET2: u12,
        reserved26: u14 = 0,
        /// OFFSET2_CH
        OFFSET2_CH: u5,
        /// OFFSET2_EN
        OFFSET2_EN: u1,
    }),
    /// offset register 3
    /// offset: 0x68
    OFR3: mmio.Mmio(packed struct(u32) {
        /// OFFSET3
        OFFSET3: u12,
        reserved26: u14 = 0,
        /// OFFSET3_CH
        OFFSET3_CH: u5,
        /// OFFSET3_EN
        OFFSET3_EN: u1,
    }),
    /// offset register 4
    /// offset: 0x6c
    OFR4: mmio.Mmio(packed struct(u32) {
        /// OFFSET4
        OFFSET4: u12,
        reserved26: u14 = 0,
        /// OFFSET4_CH
        OFFSET4_CH: u5,
        /// OFFSET4_EN
        OFFSET4_EN: u1,
    }),
    /// offset: 0x70
    reserved112: [16]u8,
    /// injected data register 1
    /// offset: 0x80
    JDR1: mmio.Mmio(packed struct(u32) {
        /// JDATA1
        JDATA1: u16,
        padding: u16 = 0,
    }),
    /// injected data register 2
    /// offset: 0x84
    JDR2: mmio.Mmio(packed struct(u32) {
        /// JDATA2
        JDATA2: u16,
        padding: u16 = 0,
    }),
    /// injected data register 3
    /// offset: 0x88
    JDR3: mmio.Mmio(packed struct(u32) {
        /// JDATA3
        JDATA3: u16,
        padding: u16 = 0,
    }),
    /// injected data register 4
    /// offset: 0x8c
    JDR4: mmio.Mmio(packed struct(u32) {
        /// JDATA4
        JDATA4: u16,
        padding: u16 = 0,
    }),
    /// offset: 0x90
    reserved144: [16]u8,
    /// Analog Watchdog 2 Configuration Register
    /// offset: 0xa0
    AWD2CR: mmio.Mmio(packed struct(u32) {
        /// AWD2CH
        AWD2CH: u19,
        padding: u13 = 0,
    }),
    /// Analog Watchdog 3 Configuration Register
    /// offset: 0xa4
    AWD3CR: mmio.Mmio(packed struct(u32) {
        /// AWD3CH
        AWD3CH: u19,
        padding: u13 = 0,
    }),
    /// offset: 0xa8
    reserved168: [8]u8,
    /// Differential Mode Selection Register 2
    /// offset: 0xb0
    DIFSEL: mmio.Mmio(packed struct(u32) {
        /// Differential mode for channels 0
        DIFSEL_0: u1,
        /// Differential mode for channels 15 to 1
        DIFSEL_1_15: u15,
        /// Differential mode for channels 18 to 16
        DIFSEL_16_18: u3,
        padding: u13 = 0,
    }),
    /// Calibration Factors
    /// offset: 0xb4
    CALFACT: mmio.Mmio(packed struct(u32) {
        /// CALFACT_S
        CALFACT_S: u7,
        reserved16: u9 = 0,
        /// CALFACT_D
        CALFACT_D: u7,
        padding: u9 = 0,
    }),
};
