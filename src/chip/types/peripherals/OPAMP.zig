const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Operational amplifiers
pub const OPAMP = extern struct {
    /// OPAMP1 control/status register
    /// offset: 0x00
    OPAMP1_CSR: mmio.Mmio(packed struct(u32) {
        /// Operational amplifier Enable
        OPAEN: u1,
        /// Operational amplifier Low Power Mode
        OPALPM: u1,
        /// Operational amplifier PGA mode
        OPAMODE: u2,
        /// Operational amplifier Programmable amplifier gain value
        PGA_GAIN: u2,
        reserved8: u2 = 0,
        /// Inverting input selection
        VM_SEL: u2,
        /// Non inverted input selection
        VP_SEL: u1,
        reserved12: u1 = 0,
        /// Calibration mode enabled
        CALON: u1,
        /// Calibration selection
        CALSEL: u1,
        /// allows to switch from AOP offset trimmed values to AOP offset
        USERTRIM: u1,
        /// Operational amplifier calibration output
        CALOUT: u1,
        reserved31: u15 = 0,
        /// Operational amplifier power supply range for stability
        OPA_RANGE: u1,
    }),
    /// OPAMP1 offset trimming register in normal mode
    /// offset: 0x04
    OPAMP1_OTR: mmio.Mmio(packed struct(u32) {
        /// Trim for NMOS differential pairs
        TRIMOFFSETN: u5,
        reserved8: u3 = 0,
        /// Trim for PMOS differential pairs
        TRIMOFFSETP: u5,
        padding: u19 = 0,
    }),
    /// OPAMP1 offset trimming register in low-power mode
    /// offset: 0x08
    OPAMP1_LPOTR: mmio.Mmio(packed struct(u32) {
        /// Trim for NMOS differential pairs
        TRIMLPOFFSETN: u5,
        reserved8: u3 = 0,
        /// Trim for PMOS differential pairs
        TRIMLPOFFSETP: u5,
        padding: u19 = 0,
    }),
    /// offset: 0x0c
    reserved12: [4]u8,
    /// OPAMP2 control/status register
    /// offset: 0x10
    OPAMP2_CSR: mmio.Mmio(packed struct(u32) {
        /// Operational amplifier Enable
        OPAEN: u1,
        /// Operational amplifier Low Power Mode
        OPALPM: u1,
        /// Operational amplifier PGA mode
        OPAMODE: u2,
        /// Operational amplifier Programmable amplifier gain value
        PGA_GAIN: u2,
        reserved8: u2 = 0,
        /// Inverting input selection
        VM_SEL: u2,
        /// Non inverted input selection
        VP_SEL: u1,
        reserved12: u1 = 0,
        /// Calibration mode enabled
        CALON: u1,
        /// Calibration selection
        CALSEL: u1,
        /// allows to switch from AOP offset trimmed values to AOP offset
        USERTRIM: u1,
        /// Operational amplifier calibration output
        CALOUT: u1,
        padding: u16 = 0,
    }),
    /// OPAMP2 offset trimming register in normal mode
    /// offset: 0x14
    OPAMP2_OTR: mmio.Mmio(packed struct(u32) {
        /// Trim for NMOS differential pairs
        TRIMOFFSETN: u5,
        reserved8: u3 = 0,
        /// Trim for PMOS differential pairs
        TRIMOFFSETP: u5,
        padding: u19 = 0,
    }),
    /// OPAMP2 offset trimming register in low-power mode
    /// offset: 0x18
    OPAMP2_LPOTR: mmio.Mmio(packed struct(u32) {
        /// Trim for NMOS differential pairs
        TRIMLPOFFSETN: u5,
        reserved8: u3 = 0,
        /// Trim for PMOS differential pairs
        TRIMLPOFFSETP: u5,
        padding: u19 = 0,
    }),
};
