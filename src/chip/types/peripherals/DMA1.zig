const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Direct memory access controller
pub const DMA1 = extern struct {
    /// interrupt status register
    /// offset: 0x00
    ISR: mmio.Mmio(packed struct(u32) {
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF1: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF1: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF1: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF1: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF2: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF2: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF2: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF2: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF3: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF3: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF3: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF3: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF4: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF4: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF4: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF4: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF5: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF5: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF5: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF5: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF6: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF6: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF6: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF6: u1,
        /// Channel x global interrupt flag (x = 1 ..7)
        GIF7: u1,
        /// Channel x transfer complete flag (x = 1 ..7)
        TCIF7: u1,
        /// Channel x half transfer flag (x = 1 ..7)
        HTIF7: u1,
        /// Channel x transfer error flag (x = 1 ..7)
        TEIF7: u1,
        padding: u4 = 0,
    }),
    /// interrupt flag clear register
    /// offset: 0x04
    IFCR: mmio.Mmio(packed struct(u32) {
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF1: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF1: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF1: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF1: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF2: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF2: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF2: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF2: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF3: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF3: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF3: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF3: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF4: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF4: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF4: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF4: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF5: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF5: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF5: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF5: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF6: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF6: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF6: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF6: u1,
        /// Channel x global interrupt clear (x = 1 ..7)
        CGIF7: u1,
        /// Channel x transfer complete clear (x = 1 ..7)
        CTCIF7: u1,
        /// Channel x half transfer clear (x = 1 ..7)
        CHTIF7: u1,
        /// Channel x transfer error clear (x = 1 ..7)
        CTEIF7: u1,
        padding: u4 = 0,
    }),
    /// channel x configuration register
    /// offset: 0x08
    CCR1: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x0c
    CNDTR1: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x10
    CPAR1: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x14
    CMAR1: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x18
    reserved24: [4]u8,
    /// channel x configuration register
    /// offset: 0x1c
    CCR2: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x20
    CNDTR2: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x24
    CPAR2: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x28
    CMAR2: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x2c
    reserved44: [4]u8,
    /// channel x configuration register
    /// offset: 0x30
    CCR3: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x34
    CNDTR3: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x38
    CPAR3: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x3c
    CMAR3: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x40
    reserved64: [4]u8,
    /// channel x configuration register
    /// offset: 0x44
    CCR4: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x48
    CNDTR4: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x4c
    CPAR4: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x50
    CMAR4: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x54
    reserved84: [4]u8,
    /// channel x configuration register
    /// offset: 0x58
    CCR5: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x5c
    CNDTR5: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x60
    CPAR5: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x64
    CMAR5: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x68
    reserved104: [4]u8,
    /// channel x configuration register
    /// offset: 0x6c
    CCR6: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x70
    CNDTR6: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x74
    CPAR6: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x78
    CMAR6: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x7c
    reserved124: [4]u8,
    /// channel x configuration register
    /// offset: 0x80
    CCR7: mmio.Mmio(packed struct(u32) {
        /// Channel enable
        EN: u1,
        /// Transfer complete interrupt enable
        TCIE: u1,
        /// Half transfer interrupt enable
        HTIE: u1,
        /// Transfer error interrupt enable
        TEIE: u1,
        /// Data transfer direction
        DIR: u1,
        /// Circular mode
        CIRC: u1,
        /// Peripheral increment mode
        PINC: u1,
        /// Memory increment mode
        MINC: u1,
        /// Peripheral size
        PSIZE: u2,
        /// Memory size
        MSIZE: u2,
        /// Channel priority level
        PL: u2,
        /// Memory to memory mode
        MEM2MEM: u1,
        padding: u17 = 0,
    }),
    /// channel x number of data register
    /// offset: 0x84
    CNDTR7: mmio.Mmio(packed struct(u32) {
        /// Number of data to transfer
        NDT: u16,
        padding: u16 = 0,
    }),
    /// channel x peripheral address register
    /// offset: 0x88
    CPAR7: mmio.Mmio(packed struct(u32) {
        /// Peripheral address
        PA: u32,
    }),
    /// channel x memory address register
    /// offset: 0x8c
    CMAR7: mmio.Mmio(packed struct(u32) {
        /// Memory address
        MA: u32,
    }),
    /// offset: 0x90
    reserved144: [24]u8,
    /// channel selection register
    /// offset: 0xa8
    CSELR: mmio.Mmio(packed struct(u32) {
        /// DMA channel 1 selection
        C1S: u4,
        /// DMA channel 2 selection
        C2S: u4,
        /// DMA channel 3 selection
        C3S: u4,
        /// DMA channel 4 selection
        C4S: u4,
        /// DMA channel 5 selection
        C5S: u4,
        /// DMA channel 6 selection
        C6S: u4,
        /// DMA channel 7 selection
        C7S: u4,
        padding: u4 = 0,
    }),
};
