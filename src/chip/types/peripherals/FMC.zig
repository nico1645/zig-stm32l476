const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Flexible memory controller
pub const FMC = extern struct {
    /// SRAM/NOR-Flash chip-select control register 1
    /// offset: 0x00
    BCR1: mmio.Mmio(packed struct(u32) {
        /// MBKEN
        MBKEN: u1,
        /// MUXEN
        MUXEN: u1,
        /// MTYP
        MTYP: u2,
        /// MWID
        MWID: u2,
        /// FACCEN
        FACCEN: u1,
        reserved8: u1 = 0,
        /// BURSTEN
        BURSTEN: u1,
        /// WAITPOL
        WAITPOL: u1,
        reserved11: u1 = 0,
        /// WAITCFG
        WAITCFG: u1,
        /// WREN
        WREN: u1,
        /// WAITEN
        WAITEN: u1,
        /// EXTMOD
        EXTMOD: u1,
        /// ASYNCWAIT
        ASYNCWAIT: u1,
        reserved19: u3 = 0,
        /// CBURSTRW
        CBURSTRW: u1,
        /// CCLKEN
        CCLKEN: u1,
        /// Write FIFO Disable
        WFDIS: u1,
        padding: u10 = 0,
    }),
    /// SRAM/NOR-Flash chip-select timing register 1
    /// offset: 0x04
    BTR1: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        /// BUSTURN
        BUSTURN: u4,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// SRAM/NOR-Flash chip-select control register 2
    /// offset: 0x08
    BCR2: mmio.Mmio(packed struct(u32) {
        /// MBKEN
        MBKEN: u1,
        /// MUXEN
        MUXEN: u1,
        /// MTYP
        MTYP: u2,
        /// MWID
        MWID: u2,
        /// FACCEN
        FACCEN: u1,
        reserved8: u1 = 0,
        /// BURSTEN
        BURSTEN: u1,
        /// WAITPOL
        WAITPOL: u1,
        /// WRAPMOD
        WRAPMOD: u1,
        /// WAITCFG
        WAITCFG: u1,
        /// WREN
        WREN: u1,
        /// WAITEN
        WAITEN: u1,
        /// EXTMOD
        EXTMOD: u1,
        /// ASYNCWAIT
        ASYNCWAIT: u1,
        reserved19: u3 = 0,
        /// CBURSTRW
        CBURSTRW: u1,
        padding: u12 = 0,
    }),
    /// SRAM/NOR-Flash chip-select timing register 2
    /// offset: 0x0c
    BTR2: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        /// BUSTURN
        BUSTURN: u4,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// SRAM/NOR-Flash chip-select control register 3
    /// offset: 0x10
    BCR3: mmio.Mmio(packed struct(u32) {
        /// MBKEN
        MBKEN: u1,
        /// MUXEN
        MUXEN: u1,
        /// MTYP
        MTYP: u2,
        /// MWID
        MWID: u2,
        /// FACCEN
        FACCEN: u1,
        reserved8: u1 = 0,
        /// BURSTEN
        BURSTEN: u1,
        /// WAITPOL
        WAITPOL: u1,
        /// WRAPMOD
        WRAPMOD: u1,
        /// WAITCFG
        WAITCFG: u1,
        /// WREN
        WREN: u1,
        /// WAITEN
        WAITEN: u1,
        /// EXTMOD
        EXTMOD: u1,
        /// ASYNCWAIT
        ASYNCWAIT: u1,
        reserved19: u3 = 0,
        /// CBURSTRW
        CBURSTRW: u1,
        padding: u12 = 0,
    }),
    /// SRAM/NOR-Flash chip-select timing register 3
    /// offset: 0x14
    BTR3: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        /// BUSTURN
        BUSTURN: u4,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// SRAM/NOR-Flash chip-select control register 4
    /// offset: 0x18
    BCR4: mmio.Mmio(packed struct(u32) {
        /// MBKEN
        MBKEN: u1,
        /// MUXEN
        MUXEN: u1,
        /// MTYP
        MTYP: u2,
        /// MWID
        MWID: u2,
        /// FACCEN
        FACCEN: u1,
        reserved8: u1 = 0,
        /// BURSTEN
        BURSTEN: u1,
        /// WAITPOL
        WAITPOL: u1,
        /// WRAPMOD
        WRAPMOD: u1,
        /// WAITCFG
        WAITCFG: u1,
        /// WREN
        WREN: u1,
        /// WAITEN
        WAITEN: u1,
        /// EXTMOD
        EXTMOD: u1,
        /// ASYNCWAIT
        ASYNCWAIT: u1,
        reserved19: u3 = 0,
        /// CBURSTRW
        CBURSTRW: u1,
        padding: u12 = 0,
    }),
    /// SRAM/NOR-Flash chip-select timing register 4
    /// offset: 0x1c
    BTR4: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        /// BUSTURN
        BUSTURN: u4,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// offset: 0x20
    reserved32: [96]u8,
    /// PC Card/NAND Flash control register 3
    /// offset: 0x80
    PCR: mmio.Mmio(packed struct(u32) {
        reserved1: u1 = 0,
        /// PWAITEN
        PWAITEN: u1,
        /// PBKEN
        PBKEN: u1,
        /// PTYP
        PTYP: u1,
        /// PWID
        PWID: u2,
        /// ECCEN
        ECCEN: u1,
        reserved9: u2 = 0,
        /// TCLR
        TCLR: u4,
        /// TAR
        TAR: u4,
        /// ECCPS
        ECCPS: u3,
        padding: u12 = 0,
    }),
    /// FIFO status and interrupt register 3
    /// offset: 0x84
    SR: mmio.Mmio(packed struct(u32) {
        /// IRS
        IRS: u1,
        /// ILS
        ILS: u1,
        /// IFS
        IFS: u1,
        /// IREN
        IREN: u1,
        /// ILEN
        ILEN: u1,
        /// IFEN
        IFEN: u1,
        /// FEMPT
        FEMPT: u1,
        padding: u25 = 0,
    }),
    /// Common memory space timing register 3
    /// offset: 0x88
    PMEM: mmio.Mmio(packed struct(u32) {
        /// MEMSETx
        MEMSETx: u8,
        /// MEMWAITx
        MEMWAITx: u8,
        /// MEMHOLDx
        MEMHOLDx: u8,
        /// MEMHIZx
        MEMHIZx: u8,
    }),
    /// Attribute memory space timing register 3
    /// offset: 0x8c
    PATT: mmio.Mmio(packed struct(u32) {
        /// ATTSETx
        ATTSETx: u8,
        /// ATTWAITx
        ATTWAITx: u8,
        /// ATTHOLDx
        ATTHOLDx: u8,
        /// ATTHIZx
        ATTHIZx: u8,
    }),
    /// offset: 0x90
    reserved144: [4]u8,
    /// ECC result register 3
    /// offset: 0x94
    ECCR: mmio.Mmio(packed struct(u32) {
        /// ECCx
        ECCx: u32,
    }),
    /// offset: 0x98
    reserved152: [108]u8,
    /// SRAM/NOR-Flash write timing registers 1
    /// offset: 0x104
    BWTR1: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        reserved20: u4 = 0,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// offset: 0x108
    reserved264: [4]u8,
    /// SRAM/NOR-Flash write timing registers 2
    /// offset: 0x10c
    BWTR2: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        reserved20: u4 = 0,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// offset: 0x110
    reserved272: [4]u8,
    /// SRAM/NOR-Flash write timing registers 3
    /// offset: 0x114
    BWTR3: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        reserved20: u4 = 0,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
    /// offset: 0x118
    reserved280: [4]u8,
    /// SRAM/NOR-Flash write timing registers 4
    /// offset: 0x11c
    BWTR4: mmio.Mmio(packed struct(u32) {
        /// ADDSET
        ADDSET: u4,
        /// ADDHLD
        ADDHLD: u4,
        /// DATAST
        DATAST: u8,
        reserved20: u4 = 0,
        /// CLKDIV
        CLKDIV: u4,
        /// DATLAT
        DATLAT: u4,
        /// ACCMOD
        ACCMOD: u2,
        padding: u2 = 0,
    }),
};
