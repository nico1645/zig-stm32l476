const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Advanced encryption standard hardware accelerator
pub const AES = extern struct {
    /// control register
    /// offset: 0x00
    CR: mmio.Mmio(packed struct(u32) {
        /// AES enable
        EN: u1,
        /// Data type selection (for data in and data out to/from the cryptographic block)
        DATATYPE: u2,
        /// AES operating mode
        MODE: u2,
        /// AES chaining mode
        CHMOD: u2,
        /// Computation Complete Flag Clear
        CCFC: u1,
        /// Error clear
        ERRC: u1,
        /// CCF flag interrupt enable
        CCFIE: u1,
        /// Error interrupt enable
        ERRIE: u1,
        /// Enable DMA management of data input phase
        DMAINEN: u1,
        /// Enable DMA management of data output phase
        DMAOUTEN: u1,
        padding: u19 = 0,
    }),
    /// status register
    /// offset: 0x04
    SR: mmio.Mmio(packed struct(u32) {
        /// Computation complete flag
        CCF: u1,
        /// Read error flag
        RDERR: u1,
        /// Write error flag
        WRERR: u1,
        padding: u29 = 0,
    }),
    /// data input register
    /// offset: 0x08
    DINR: mmio.Mmio(packed struct(u32) {
        /// Data Input Register
        AES_DINR: u32,
    }),
    /// data output register
    /// offset: 0x0c
    DOUTR: mmio.Mmio(packed struct(u32) {
        /// Data output register
        AES_DOUTR: u32,
    }),
    /// key register 0
    /// offset: 0x10
    KEYR0: mmio.Mmio(packed struct(u32) {
        /// Data Output Register (LSB key [31:0])
        AES_KEYR0: u32,
    }),
    /// key register 1
    /// offset: 0x14
    KEYR1: mmio.Mmio(packed struct(u32) {
        /// AES key register (key [63:32])
        AES_KEYR1: u32,
    }),
    /// key register 2
    /// offset: 0x18
    KEYR2: mmio.Mmio(packed struct(u32) {
        /// AES key register (key [95:64])
        AES_KEYR2: u32,
    }),
    /// key register 3
    /// offset: 0x1c
    KEYR3: mmio.Mmio(packed struct(u32) {
        /// AES key register (MSB key [127:96])
        AES_KEYR3: u32,
    }),
    /// initialization vector register 0
    /// offset: 0x20
    IVR0: mmio.Mmio(packed struct(u32) {
        /// initialization vector register (LSB IVR [31:0])
        AES_IVR0: u32,
    }),
    /// initialization vector register 1
    /// offset: 0x24
    IVR1: mmio.Mmio(packed struct(u32) {
        /// Initialization Vector Register (IVR [63:32])
        AES_IVR1: u32,
    }),
    /// initialization vector register 2
    /// offset: 0x28
    IVR2: mmio.Mmio(packed struct(u32) {
        /// Initialization Vector Register (IVR [95:64])
        AES_IVR2: u32,
    }),
    /// initialization vector register 3
    /// offset: 0x2c
    IVR3: mmio.Mmio(packed struct(u32) {
        /// Initialization Vector Register (MSB IVR [127:96])
        AES_IVR3: u32,
    }),
};
