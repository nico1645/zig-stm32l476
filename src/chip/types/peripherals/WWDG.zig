const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// System window watchdog
pub const WWDG = extern struct {
    /// Control register
    /// offset: 0x00
    CR: mmio.Mmio(packed struct(u32) {
        /// 7-bit counter (MSB to LSB)
        T: u7,
        /// Activation bit
        WDGA: u1,
        padding: u24 = 0,
    }),
    /// Configuration register
    /// offset: 0x04
    CFR: mmio.Mmio(packed struct(u32) {
        /// 7-bit window value
        W: u7,
        /// Timer base
        WDGTB: u2,
        /// Early wakeup interrupt
        EWI: u1,
        padding: u22 = 0,
    }),
    /// Status register
    /// offset: 0x08
    SR: mmio.Mmio(packed struct(u32) {
        /// Early wakeup interrupt flag
        EWIF: u1,
        padding: u31 = 0,
    }),
};
