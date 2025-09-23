const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Comparator
pub const COMP = extern struct {
    /// Comparator 1 control and status register
    /// offset: 0x00
    COMP1_CSR: mmio.Mmio(packed struct(u32) {
        /// Comparator 1 enable bit
        COMP1_EN: u1,
        reserved2: u1 = 0,
        /// Power Mode of the comparator 1
        COMP1_PWRMODE: u2,
        /// Comparator 1 Input Minus connection configuration bit
        COMP1_INMSEL: u3,
        /// Comparator1 input plus selection bit
        COMP1_INPSEL: u1,
        reserved15: u7 = 0,
        /// Comparator 1 polarity selection bit
        COMP1_POLARITY: u1,
        /// Comparator 1 hysteresis selection bits
        COMP1_HYST: u2,
        /// Comparator 1 blanking source selection bits
        COMP1_BLANKING: u3,
        reserved22: u1 = 0,
        /// Scaler bridge enable
        COMP1_BRGEN: u1,
        /// Voltage scaler enable bit
        COMP1_SCALEN: u1,
        reserved30: u6 = 0,
        /// Comparator 1 output status bit
        COMP1_VALUE: u1,
        /// COMP1_CSR register lock bit
        COMP1_LOCK: u1,
    }),
    /// Comparator 2 control and status register
    /// offset: 0x04
    COMP2_CSR: mmio.Mmio(packed struct(u32) {
        /// Comparator 2 enable bit
        COMP2_EN: u1,
        reserved2: u1 = 0,
        /// Power Mode of the comparator 2
        COMP2_PWRMODE: u2,
        /// Comparator 2 Input Minus connection configuration bit
        COMP2_INMSEL: u3,
        /// Comparator 2 Input Plus connection configuration bit
        COMP2_INPSEL: u1,
        reserved9: u1 = 0,
        /// Windows mode selection bit
        COMP2_WINMODE: u1,
        reserved15: u5 = 0,
        /// Comparator 2 polarity selection bit
        COMP2_POLARITY: u1,
        /// Comparator 2 hysteresis selection bits
        COMP2_HYST: u2,
        /// Comparator 2 blanking source selection bits
        COMP2_BLANKING: u3,
        reserved22: u1 = 0,
        /// Scaler bridge enable
        COMP2_BRGEN: u1,
        /// Voltage scaler enable bit
        COMP2_SCALEN: u1,
        reserved30: u6 = 0,
        /// Comparator 2 output status bit
        COMP2_VALUE: u1,
        /// COMP2_CSR register lock bit
        COMP2_LOCK: u1,
    }),
};
