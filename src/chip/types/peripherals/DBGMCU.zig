const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Debug support
pub const DBGMCU = extern struct {
    /// MCU Device ID Code Register
    /// offset: 0x00
    IDCODE: mmio.Mmio(packed struct(u32) {
        /// Device Identifier
        DEV_ID: u16,
        /// Revision Identifier
        REV_ID: u16,
    }),
    /// Debug MCU Configuration Register
    /// offset: 0x04
    CR: mmio.Mmio(packed struct(u32) {
        /// Debug Sleep Mode
        DBG_SLEEP: u1,
        /// Debug Stop Mode
        DBG_STOP: u1,
        /// Debug Standby Mode
        DBG_STANDBY: u1,
        reserved5: u2 = 0,
        /// Trace pin assignment control
        TRACE_IOEN: u1,
        /// Trace pin assignment control
        TRACE_MODE: u2,
        padding: u24 = 0,
    }),
    /// APB Low Freeze Register 1
    /// offset: 0x08
    APB1_FZR1: mmio.Mmio(packed struct(u32) {
        /// Debug Timer 2 stopped when Core is halted
        DBG_TIMER2_STOP: u1,
        /// TIM3 counter stopped when core is halted
        DBG_TIM3_STOP: u1,
        /// TIM4 counter stopped when core is halted
        DBG_TIM4_STOP: u1,
        /// TIM5 counter stopped when core is halted
        DBG_TIM5_STOP: u1,
        /// Debug Timer 6 stopped when Core is halted
        DBG_TIMER6_STOP: u1,
        /// TIM7 counter stopped when core is halted
        DBG_TIM7_STOP: u1,
        reserved10: u4 = 0,
        /// Debug RTC stopped when Core is halted
        DBG_RTC_STOP: u1,
        /// Debug Window Wachdog stopped when Core is halted
        DBG_WWDG_STOP: u1,
        /// Debug Independent Wachdog stopped when Core is halted
        DBG_IWDG_STOP: u1,
        reserved21: u8 = 0,
        /// I2C1 SMBUS timeout mode stopped when core is halted
        DBG_I2C1_STOP: u1,
        /// I2C2 SMBUS timeout mode stopped when core is halted
        DBG_I2C2_STOP: u1,
        /// I2C3 SMBUS timeout counter stopped when core is halted
        DBG_I2C3_STOP: u1,
        reserved25: u1 = 0,
        /// bxCAN stopped when core is halted
        DBG_CAN_STOP: u1,
        reserved31: u5 = 0,
        /// LPTIM1 counter stopped when core is halted
        DBG_LPTIMER_STOP: u1,
    }),
    /// APB Low Freeze Register 2
    /// offset: 0x0c
    APB1_FZR2: mmio.Mmio(packed struct(u32) {
        reserved5: u5 = 0,
        /// LPTIM2 counter stopped when core is halted
        DBG_LPTIM2_STOP: u1,
        padding: u26 = 0,
    }),
    /// APB High Freeze Register
    /// offset: 0x10
    APB2_FZR: mmio.Mmio(packed struct(u32) {
        reserved11: u11 = 0,
        /// TIM1 counter stopped when core is halted
        DBG_TIM1_STOP: u1,
        reserved13: u1 = 0,
        /// TIM8 counter stopped when core is halted
        DBG_TIM8_STOP: u1,
        reserved16: u2 = 0,
        /// TIM15 counter stopped when core is halted
        DBG_TIM15_STOP: u1,
        /// TIM16 counter stopped when core is halted
        DBG_TIM16_STOP: u1,
        /// TIM17 counter stopped when core is halted
        DBG_TIM17_STOP: u1,
        padding: u13 = 0,
    }),
};
