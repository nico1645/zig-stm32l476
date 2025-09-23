const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Serial peripheral interface/Inter-IC sound
pub const SPI1 = extern struct {
    /// control register 1
    /// offset: 0x00
    CR1: mmio.Mmio(packed struct(u32) {
        /// Clock phase
        CPHA: u1,
        /// Clock polarity
        CPOL: u1,
        /// Master selection
        MSTR: u1,
        /// Baud rate control
        BR: u3,
        /// SPI enable
        SPE: u1,
        /// Frame format
        LSBFIRST: u1,
        /// Internal slave select
        SSI: u1,
        /// Software slave management
        SSM: u1,
        /// Receive only
        RXONLY: u1,
        /// Data frame format
        DFF: u1,
        /// CRC transfer next
        CRCNEXT: u1,
        /// Hardware CRC calculation enable
        CRCEN: u1,
        /// Output enable in bidirectional mode
        BIDIOE: u1,
        /// Bidirectional data mode enable
        BIDIMODE: u1,
        padding: u16 = 0,
    }),
    /// control register 2
    /// offset: 0x04
    CR2: mmio.Mmio(packed struct(u32) {
        /// Rx buffer DMA enable
        RXDMAEN: u1,
        /// Tx buffer DMA enable
        TXDMAEN: u1,
        /// SS output enable
        SSOE: u1,
        /// NSS pulse management
        NSSP: u1,
        /// Frame format
        FRF: u1,
        /// Error interrupt enable
        ERRIE: u1,
        /// RX buffer not empty interrupt enable
        RXNEIE: u1,
        /// Tx buffer empty interrupt enable
        TXEIE: u1,
        /// Data size
        DS: u4,
        /// FIFO reception threshold
        FRXTH: u1,
        /// Last DMA transfer for reception
        LDMA_RX: u1,
        /// Last DMA transfer for transmission
        LDMA_TX: u1,
        padding: u17 = 0,
    }),
    /// status register
    /// offset: 0x08
    SR: mmio.Mmio(packed struct(u32) {
        /// Receive buffer not empty
        RXNE: u1,
        /// Transmit buffer empty
        TXE: u1,
        reserved4: u2 = 0,
        /// CRC error flag
        CRCERR: u1,
        /// Mode fault
        MODF: u1,
        /// Overrun flag
        OVR: u1,
        /// Busy flag
        BSY: u1,
        /// TI frame format error
        TIFRFE: u1,
        /// FIFO reception level
        FRLVL: u2,
        /// FIFO transmission level
        FTLVL: u2,
        padding: u19 = 0,
    }),
    /// data register
    /// offset: 0x0c
    DR: mmio.Mmio(packed struct(u32) {
        /// Data register
        DR: u16,
        padding: u16 = 0,
    }),
    /// CRC polynomial register
    /// offset: 0x10
    CRCPR: mmio.Mmio(packed struct(u32) {
        /// CRC polynomial register
        CRCPOLY: u16,
        padding: u16 = 0,
    }),
    /// RX CRC register
    /// offset: 0x14
    RXCRCR: mmio.Mmio(packed struct(u32) {
        /// Rx CRC register
        RxCRC: u16,
        padding: u16 = 0,
    }),
    /// TX CRC register
    /// offset: 0x18
    TXCRCR: mmio.Mmio(packed struct(u32) {
        /// Tx CRC register
        TxCRC: u16,
        padding: u16 = 0,
    }),
};
