const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Inter-integrated circuit
pub const I2C1 = extern struct {
    /// Control register 1
    /// offset: 0x00
    CR1: mmio.Mmio(packed struct(u32) {
        /// Peripheral enable
        PE: u1,
        /// TX Interrupt enable
        TXIE: u1,
        /// RX Interrupt enable
        RXIE: u1,
        /// Address match interrupt enable (slave only)
        ADDRIE: u1,
        /// Not acknowledge received interrupt enable
        NACKIE: u1,
        /// STOP detection Interrupt enable
        STOPIE: u1,
        /// Transfer Complete interrupt enable
        TCIE: u1,
        /// Error interrupts enable
        ERRIE: u1,
        /// Digital noise filter
        DNF: u4,
        /// Analog noise filter OFF
        ANFOFF: u1,
        reserved14: u1 = 0,
        /// DMA transmission requests enable
        TXDMAEN: u1,
        /// DMA reception requests enable
        RXDMAEN: u1,
        /// Slave byte control
        SBC: u1,
        /// Clock stretching disable
        NOSTRETCH: u1,
        /// Wakeup from STOP enable
        WUPEN: u1,
        /// General call enable
        GCEN: u1,
        /// SMBus Host address enable
        SMBHEN: u1,
        /// SMBus Device Default address enable
        SMBDEN: u1,
        /// SMBUS alert enable
        ALERTEN: u1,
        /// PEC enable
        PECEN: u1,
        padding: u8 = 0,
    }),
    /// Control register 2
    /// offset: 0x04
    CR2: mmio.Mmio(packed struct(u32) {
        /// Slave address bit (master mode)
        SADD: u10,
        /// Transfer direction (master mode)
        RD_WRN: u1,
        /// 10-bit addressing mode (master mode)
        ADD10: u1,
        /// 10-bit address header only read direction (master receiver mode)
        HEAD10R: u1,
        /// Start generation
        START: u1,
        /// Stop generation (master mode)
        STOP: u1,
        /// NACK generation (slave mode)
        NACK: u1,
        /// Number of bytes
        NBYTES: u8,
        /// NBYTES reload mode
        RELOAD: u1,
        /// Automatic end mode (master mode)
        AUTOEND: u1,
        /// Packet error checking byte
        PECBYTE: u1,
        padding: u5 = 0,
    }),
    /// Own address register 1
    /// offset: 0x08
    OAR1: mmio.Mmio(packed struct(u32) {
        /// Interface address
        OA1: u10,
        /// Own Address 1 10-bit mode
        OA1MODE: u1,
        reserved15: u4 = 0,
        /// Own Address 1 enable
        OA1EN: u1,
        padding: u16 = 0,
    }),
    /// Own address register 2
    /// offset: 0x0c
    OAR2: mmio.Mmio(packed struct(u32) {
        reserved1: u1 = 0,
        /// Interface address
        OA2: u7,
        /// Own Address 2 masks
        OA2MSK: u3,
        reserved15: u4 = 0,
        /// Own Address 2 enable
        OA2EN: u1,
        padding: u16 = 0,
    }),
    /// Timing register
    /// offset: 0x10
    TIMINGR: mmio.Mmio(packed struct(u32) {
        /// SCL low period (master mode)
        SCLL: u8,
        /// SCL high period (master mode)
        SCLH: u8,
        /// Data hold time
        SDADEL: u4,
        /// Data setup time
        SCLDEL: u4,
        reserved28: u4 = 0,
        /// Timing prescaler
        PRESC: u4,
    }),
    /// Status register 1
    /// offset: 0x14
    TIMEOUTR: mmio.Mmio(packed struct(u32) {
        /// Bus timeout A
        TIMEOUTA: u12,
        /// Idle clock timeout detection
        TIDLE: u1,
        reserved15: u2 = 0,
        /// Clock timeout enable
        TIMOUTEN: u1,
        /// Bus timeout B
        TIMEOUTB: u12,
        reserved31: u3 = 0,
        /// Extended clock timeout enable
        TEXTEN: u1,
    }),
    /// Interrupt and Status register
    /// offset: 0x18
    ISR: mmio.Mmio(packed struct(u32) {
        /// Transmit data register empty (transmitters)
        TXE: u1,
        /// Transmit interrupt status (transmitters)
        TXIS: u1,
        /// Receive data register not empty (receivers)
        RXNE: u1,
        /// Address matched (slave mode)
        ADDR: u1,
        /// Not acknowledge received flag
        NACKF: u1,
        /// Stop detection flag
        STOPF: u1,
        /// Transfer Complete (master mode)
        TC: u1,
        /// Transfer Complete Reload
        TCR: u1,
        /// Bus error
        BERR: u1,
        /// Arbitration lost
        ARLO: u1,
        /// Overrun/Underrun (slave mode)
        OVR: u1,
        /// PEC Error in reception
        PECERR: u1,
        /// Timeout or t_low detection flag
        TIMEOUT: u1,
        /// SMBus alert
        ALERT: u1,
        reserved15: u1 = 0,
        /// Bus busy
        BUSY: u1,
        /// Transfer direction (Slave mode)
        DIR: u1,
        /// Address match code (Slave mode)
        ADDCODE: u7,
        padding: u8 = 0,
    }),
    /// Interrupt clear register
    /// offset: 0x1c
    ICR: mmio.Mmio(packed struct(u32) {
        reserved3: u3 = 0,
        /// Address Matched flag clear
        ADDRCF: u1,
        /// Not Acknowledge flag clear
        NACKCF: u1,
        /// Stop detection flag clear
        STOPCF: u1,
        reserved8: u2 = 0,
        /// Bus error flag clear
        BERRCF: u1,
        /// Arbitration lost flag clear
        ARLOCF: u1,
        /// Overrun/Underrun flag clear
        OVRCF: u1,
        /// PEC Error flag clear
        PECCF: u1,
        /// Timeout detection flag clear
        TIMOUTCF: u1,
        /// Alert flag clear
        ALERTCF: u1,
        padding: u18 = 0,
    }),
    /// PEC register
    /// offset: 0x20
    PECR: mmio.Mmio(packed struct(u32) {
        /// Packet error checking register
        PEC: u8,
        padding: u24 = 0,
    }),
    /// Receive data register
    /// offset: 0x24
    RXDR: mmio.Mmio(packed struct(u32) {
        /// 8-bit receive data
        RXDATA: u8,
        padding: u24 = 0,
    }),
    /// Transmit data register
    /// offset: 0x28
    TXDR: mmio.Mmio(packed struct(u32) {
        /// 8-bit transmit data
        TXDATA: u8,
        padding: u24 = 0,
    }),
};
