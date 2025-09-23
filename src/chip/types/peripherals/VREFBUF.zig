const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Voltage reference buffer
pub const VREFBUF = extern struct {
    /// VREF control and status register
    /// offset: 0x00
    CSR: mmio.Mmio(packed struct(u32) {
        /// Voltage reference buffer enable
        ENVR: u1,
        /// High impedance mode
        HIZ: u1,
        /// Voltage reference scale
        VRS: u1,
        /// Voltage reference buffer ready
        VRR: u1,
        padding: u28 = 0,
    }),
    /// calibration control register
    /// offset: 0x04
    CCR: mmio.Mmio(packed struct(u32) {
        /// Trimming code
        TRIM: u6,
        padding: u26 = 0,
    }),
};
