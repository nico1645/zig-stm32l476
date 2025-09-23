const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// System configuration controller
pub const SYSCFG = extern struct {
    /// memory remap register
    /// offset: 0x00
    MEMRMP: mmio.Mmio(packed struct(u32) {
        /// Memory mapping selection
        MEM_MODE: u3,
        /// QUADSPI memory mapping swap
        QFS: u1,
        reserved8: u4 = 0,
        /// Flash Bank mode selection
        FB_MODE: u1,
        padding: u23 = 0,
    }),
    /// configuration register 1
    /// offset: 0x04
    CFGR1: mmio.Mmio(packed struct(u32) {
        /// Firewall disable
        FWDIS: u1,
        reserved8: u7 = 0,
        /// I/O analog switch voltage booster enable
        BOOSTEN: u1,
        reserved16: u7 = 0,
        /// Fast-mode Plus (Fm+) driving capability activation on PB6
        I2C_PB6_FMP: u1,
        /// Fast-mode Plus (Fm+) driving capability activation on PB7
        I2C_PB7_FMP: u1,
        /// Fast-mode Plus (Fm+) driving capability activation on PB8
        I2C_PB8_FMP: u1,
        /// Fast-mode Plus (Fm+) driving capability activation on PB9
        I2C_PB9_FMP: u1,
        /// I2C1 Fast-mode Plus driving capability activation
        I2C1_FMP: u1,
        /// I2C2 Fast-mode Plus driving capability activation
        I2C2_FMP: u1,
        /// I2C3 Fast-mode Plus driving capability activation
        I2C3_FMP: u1,
        reserved26: u3 = 0,
        /// Floating Point Unit interrupts enable bits
        FPU_IE: u6,
    }),
    /// external interrupt configuration register 1
    /// offset: 0x08
    EXTICR1: mmio.Mmio(packed struct(u32) {
        /// EXTI 0 configuration bits
        EXTI0: u3,
        reserved4: u1 = 0,
        /// EXTI 1 configuration bits
        EXTI1: u3,
        reserved8: u1 = 0,
        /// EXTI 2 configuration bits
        EXTI2: u3,
        reserved12: u1 = 0,
        /// EXTI 3 configuration bits
        EXTI3: u3,
        padding: u17 = 0,
    }),
    /// external interrupt configuration register 2
    /// offset: 0x0c
    EXTICR2: mmio.Mmio(packed struct(u32) {
        /// EXTI 4 configuration bits
        EXTI4: u3,
        reserved4: u1 = 0,
        /// EXTI 5 configuration bits
        EXTI5: u3,
        reserved8: u1 = 0,
        /// EXTI 6 configuration bits
        EXTI6: u3,
        reserved12: u1 = 0,
        /// EXTI 7 configuration bits
        EXTI7: u3,
        padding: u17 = 0,
    }),
    /// external interrupt configuration register 3
    /// offset: 0x10
    EXTICR3: mmio.Mmio(packed struct(u32) {
        /// EXTI 8 configuration bits
        EXTI8: u3,
        reserved4: u1 = 0,
        /// EXTI 9 configuration bits
        EXTI9: u3,
        reserved8: u1 = 0,
        /// EXTI 10 configuration bits
        EXTI10: u3,
        reserved12: u1 = 0,
        /// EXTI 11 configuration bits
        EXTI11: u3,
        padding: u17 = 0,
    }),
    /// external interrupt configuration register 4
    /// offset: 0x14
    EXTICR4: mmio.Mmio(packed struct(u32) {
        /// EXTI12 configuration bits
        EXTI12: u3,
        reserved4: u1 = 0,
        /// EXTI13 configuration bits
        EXTI13: u3,
        reserved8: u1 = 0,
        /// EXTI14 configuration bits
        EXTI14: u3,
        reserved12: u1 = 0,
        /// EXTI15 configuration bits
        EXTI15: u3,
        padding: u17 = 0,
    }),
    /// SCSR
    /// offset: 0x18
    SCSR: mmio.Mmio(packed struct(u32) {
        /// SRAM2 Erase
        SRAM2ER: u1,
        /// SRAM2 busy by erase operation
        SRAM2BSY: u1,
        padding: u30 = 0,
    }),
    /// CFGR2
    /// offset: 0x1c
    CFGR2: mmio.Mmio(packed struct(u32) {
        /// Cortex-M4 LOCKUP (Hardfault) output enable bit
        CLL: u1,
        /// SRAM2 parity lock bit
        SPL: u1,
        /// PVD lock enable bit
        PVDL: u1,
        /// ECC Lock
        ECCL: u1,
        reserved8: u4 = 0,
        /// SRAM2 parity error flag
        SPF: u1,
        padding: u23 = 0,
    }),
    /// SWPR
    /// offset: 0x20
    SWPR: mmio.Mmio(packed struct(u32) {
        /// P0WP
        P0WP: u1,
        /// P1WP
        P1WP: u1,
        /// P2WP
        P2WP: u1,
        /// P3WP
        P3WP: u1,
        /// P4WP
        P4WP: u1,
        /// P5WP
        P5WP: u1,
        /// P6WP
        P6WP: u1,
        /// P7WP
        P7WP: u1,
        /// P8WP
        P8WP: u1,
        /// P9WP
        P9WP: u1,
        /// P10WP
        P10WP: u1,
        /// P11WP
        P11WP: u1,
        /// P12WP
        P12WP: u1,
        /// P13WP
        P13WP: u1,
        /// P14WP
        P14WP: u1,
        /// P15WP
        P15WP: u1,
        /// P16WP
        P16WP: u1,
        /// P17WP
        P17WP: u1,
        /// P18WP
        P18WP: u1,
        /// P19WP
        P19WP: u1,
        /// P20WP
        P20WP: u1,
        /// P21WP
        P21WP: u1,
        /// P22WP
        P22WP: u1,
        /// P23WP
        P23WP: u1,
        /// P24WP
        P24WP: u1,
        /// P25WP
        P25WP: u1,
        /// P26WP
        P26WP: u1,
        /// P27WP
        P27WP: u1,
        /// P28WP
        P28WP: u1,
        /// P29WP
        P29WP: u1,
        /// P30WP
        P30WP: u1,
        /// SRAM2 page 31 write protection
        P31WP: u1,
    }),
    /// SKR
    /// offset: 0x24
    SKR: mmio.Mmio(packed struct(u32) {
        /// SRAM2 write protection key for software erase
        KEY: u8,
        padding: u24 = 0,
    }),
};
