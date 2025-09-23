const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Firewall
pub const FIREWALL = extern struct {
    /// Code segment start address
    /// offset: 0x00
    CSSA: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// code segment start address
        ADD: u16,
        padding: u8 = 0,
    }),
    /// Code segment length
    /// offset: 0x04
    CSL: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// code segment length
        LENG: u14,
        padding: u10 = 0,
    }),
    /// Non-volatile data segment start address
    /// offset: 0x08
    NVDSSA: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// Non-volatile data segment start address
        ADD: u16,
        padding: u8 = 0,
    }),
    /// Non-volatile data segment length
    /// offset: 0x0c
    NVDSL: mmio.Mmio(packed struct(u32) {
        reserved8: u8 = 0,
        /// Non-volatile data segment length
        LENG: u14,
        padding: u10 = 0,
    }),
    /// Volatile data segment start address
    /// offset: 0x10
    VDSSA: mmio.Mmio(packed struct(u32) {
        reserved6: u6 = 0,
        /// Volatile data segment start address
        ADD: u10,
        padding: u16 = 0,
    }),
    /// Volatile data segment length
    /// offset: 0x14
    VDSL: mmio.Mmio(packed struct(u32) {
        reserved6: u6 = 0,
        /// Non-volatile data segment length
        LENG: u10,
        padding: u16 = 0,
    }),
    /// offset: 0x18
    reserved24: [8]u8,
    /// Configuration register
    /// offset: 0x20
    CR: mmio.Mmio(packed struct(u32) {
        /// Firewall pre alarm
        FPA: u1,
        /// Volatile data shared
        VDS: u1,
        /// Volatile data execution
        VDE: u1,
        padding: u29 = 0,
    }),
};
