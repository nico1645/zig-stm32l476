const mmio = @import("microzig").mmio;
const types = @import("../../types.zig");

/// Liquid crystal display controller
pub const LCD = extern struct {
    /// LCD control register
    /// offset: 0x00
    LCD_CR: mmio.Mmio(packed struct(u32) {
        /// LCD controller enable This bit is set by software to enable the LCD Controller/Driver. It is cleared by software to turn off the LCD at the beginning of the next frame. When the LCD is disabled all COM and SEG pins are driven to V<sub>SS</sub>.
        LCDEN: enum(u1) {
            /// LCD controller disabled
            B_0x0 = 0x0,
            /// LCD controller enabled
            B_0x1 = 0x1,
        },
        /// Voltage source selection The VSEL bit determines the voltage source for the LCD.
        VSEL: enum(u1) {
            /// Internal source (voltage step-up converter)
            B_0x0 = 0x0,
            /// External source (VLCD pin)
            B_0x1 = 0x1,
        },
        /// Duty selection These bits determine the duty cycle.Unused COM pins can serve as general purpose input pins if COMIN is set. Values 101, 110 and 111 are forbidden. Others: Reserved
        DUTY: enum(u3) {
            /// Static duty
            B_0x0 = 0x0,
            /// 1/2 duty
            B_0x1 = 0x1,
            /// 1/3 duty
            B_0x2 = 0x2,
            /// 1/4 duty
            B_0x3 = 0x3,
            /// 1/8 duty
            B_0x4 = 0x4,
            _,
        },
        /// Bias selector These bits determine the bias used. Value 11 is forbidden.
        BIAS: enum(u2) {
            /// Bias 1/4
            B_0x0 = 0x0,
            /// Bias 1/2
            B_0x1 = 0x1,
            /// Bias 1/3
            B_0x2 = 0x2,
            _,
        },
        /// Mux segment enable This bit is used to enable SEG pin remapping. Four SEG pins can be multiplexed with SEG[31:28] or SEG[15:12]. See Sectionm19.3.7.
        MUX_SEG: enum(u1) {
            /// SEG pin multiplexing disabled
            B_0x0 = 0x0,
            /// SEG[31:28] are multiplexed with SEG[43:40]
            B_0x1 = 0x1,
        },
        /// Voltage output buffer enable This bit is used to enable/disable the voltage output buffer for higher driving capability.
        BUFEN: enum(u1) {
            /// Output buffer disabled
            B_0x0 = 0x0,
            /// Output buffer enabled
            B_0x1 = 0x1,
        },
        padding: u23 = 0,
    }),
    /// LCD frame control register
    /// offset: 0x04
    LCD_FCR: mmio.Mmio(packed struct(u32) {
        /// High drive enable This bit is written by software to enable a low resistance divider. Displays with high internal resistance may need a longer drive time to achieve satisfactory contrast. This bit is useful in this case if some additional power consumption can be tolerated.
        HD: enum(u1) {
            /// Permanent high drive disabled
            B_0x0 = 0x0,
            /// Permanent high drive enabled. When HD=1, then the PON bits have to be programmed tom001.
            B_0x1 = 0x1,
        },
        /// Start of frame interrupt enable This bit is set and cleared by software.
        SOFIE: enum(u1) {
            /// LCD start-of-frame interrupt disabled
            B_0x0 = 0x0,
            /// LCD start-of-frame interrupt enabled
            B_0x1 = 0x1,
        },
        reserved3: u1 = 0,
        /// Update display done interrupt enable This bit is set and cleared by software.
        UDDIE: enum(u1) {
            /// LCD Update display done interrupt disabled
            B_0x0 = 0x0,
            /// LCD Update display done interrupt enabled
            B_0x1 = 0x1,
        },
        /// Pulse ON duration These bits are written by software to define the pulse duration in terms of ck_ps pulses. Amshort pulse leads to lower power consumption, but displays with high internal resistance may need a longer pulse to achieve satisfactory contrast. Note that the pulse is never longer than one half prescaled LCD clock period. PON duration example with LCDCLK = 32.768mkHz and PS=0x03:
        PON: enum(u3) {
            /// 0 ms
            B_0x0 = 0x0,
            /// 244 ms
            B_0x1 = 0x1,
            /// 488 ms
            B_0x2 = 0x2,
            /// 782 ms
            B_0x3 = 0x3,
            /// 976 ms
            B_0x4 = 0x4,
            /// 1.22 ms
            B_0x5 = 0x5,
            /// 1.46 ms
            B_0x6 = 0x6,
            /// 1.71 ms
            B_0x7 = 0x7,
        },
        /// Dead time duration These bits are written by software to configure the length of the dead time between frames. During the dead time the COM and SEG voltage levels are held at 0 V to reduce the contrast without modifying the frame rate. ......
        DEAD: enum(u3) {
            /// No dead time
            B_0x0 = 0x0,
            /// 1 phase period dead time
            B_0x1 = 0x1,
            /// 2 phase period dead time
            B_0x2 = 0x2,
            /// 7 phase period dead time
            B_0x7 = 0x7,
            _,
        },
        /// Contrast control
        CC: enum(u3) {
            /// V<sub>LCD0</sub>
            B_0x0 = 0x0,
            /// V<sub>LCD1</sub>
            B_0x1 = 0x1,
            /// V<sub>LCD2</sub>
            B_0x2 = 0x2,
            /// V<sub>LCD3</sub>
            B_0x3 = 0x3,
            /// V<sub>LCD4</sub>
            B_0x4 = 0x4,
            /// V<sub>LCD5</sub>
            B_0x5 = 0x5,
            /// V<sub>LCD6</sub>
            B_0x6 = 0x6,
            /// V<sub>LCD7</sub>
            B_0x7 = 0x7,
        },
        /// Blink frequency selection
        BLINKF: enum(u3) {
            /// f<sub>LCD</sub>/8
            B_0x0 = 0x0,
            /// f<sub>LCD</sub>/16
            B_0x1 = 0x1,
            /// f<sub>LCD</sub>/32
            B_0x2 = 0x2,
            /// f<sub>LCD</sub>/64
            B_0x3 = 0x3,
            /// f<sub>LCD</sub>/128
            B_0x4 = 0x4,
            /// f<sub>LCD</sub>/256
            B_0x5 = 0x5,
            /// f<sub>LCD</sub>/512
            B_0x6 = 0x6,
            /// f<sub>LCD</sub>/1024
            B_0x7 = 0x7,
        },
        /// Blink mode selection
        BLINK: enum(u2) {
            /// Blink disabled
            B_0x0 = 0x0,
            /// Blink enabled on SEG[0], COM[0] (1 pixel)
            B_0x1 = 0x1,
            /// Blink enabled on SEG[0], all COMs (up to 8 pixels depending on the programmed duty)
            B_0x2 = 0x2,
            /// Blink enabled on all SEGs and all COMs (all pixels)
            B_0x3 = 0x3,
        },
        /// DIV clock divider
        DIV: enum(u4) {
            /// ck_div = ck_ps/16
            B_0x0 = 0x0,
            /// ck_div = ck_ps/17
            B_0x1 = 0x1,
            /// ck_div = ck_ps/31
            B_0xF = 0xf,
            _,
        },
        /// PS 16-bit prescaler
        PS: enum(u4) {
            /// ck_ps = LCDCLK
            B_0x0 = 0x0,
            /// ck_ps = LCDCLK/2
            B_0x1 = 0x1,
            /// ck_ps = LCDCLK/32768
            B_0xF = 0xf,
            _,
        },
        padding: u6 = 0,
    }),
    /// LCD status register
    /// offset: 0x08
    LCD_SR: mmio.Mmio(packed struct(u32) {
        /// LCD enabled status This bit is set and cleared by hardware. It indicates the LCD controller status. The ENS bit is set immediately when the LCDEN bit in the LCD_CR goes from 0 to 1. On deactivation it reflects the real status of LCD so it becomes 0 at the end of the last displayed frame.
        ENS: enum(u1) {
            /// LCD controller disabled
            B_0x0 = 0x0,
            /// LCD controller enabled
            B_0x1 = 0x1,
        },
        /// Start-of-frame flag This bit is set by hardware at the beginning of a new frame, at the same time as the display data is updated. It is cleared by writing a 1 to the SOFC bit in the LCD_CLR register. The bit clear has priority over the set.
        SOF: enum(u1) {
            /// No event
            B_0x0 = 0x0,
            /// Start-of-frame event occurred.
            B_0x1 = 0x1,
        },
        /// Update display request
        UDR: enum(u1) {
            /// No effect
            B_0x0 = 0x0,
            /// Update display request
            B_0x1 = 0x1,
        },
        /// Update display done This bit is set by hardware. It is cleared by writing 1 to the UDDC bit in the LCD_CLR register. The bit set has priority over the clear. If the device is in Stop mode (PCLK not provided), UDD does not generate an interrupt even if UDDIE = 1. If the display is not enabled the UDD interrupt never occurs.
        UDD: enum(u1) {
            /// No event
            B_0x0 = 0x0,
            /// Update Display Request done.
            B_0x1 = 0x1,
        },
        /// Ready flag This bit is set and cleared by hardware. It indicates the status of the step-up converter.
        RDY: enum(u1) {
            /// Not ready
            B_0x0 = 0x0,
            /// Step-up converter is enabled and ready to provide the correct voltage.
            B_0x1 = 0x1,
        },
        /// LCD frame control register synchronization flag This bit is set by hardware each time the LCD_FCR register is updated in the LCDCLK domain. It is cleared by hardware when writing to the LCD_FCR register.
        FCRSF: enum(u1) {
            /// LCD frame control register not yet synchronized
            B_0x0 = 0x0,
            /// LCD frame control register synchronized
            B_0x1 = 0x1,
        },
        padding: u26 = 0,
    }),
    /// LCD clear register
    /// offset: 0x0c
    LCD_CLR: mmio.Mmio(packed struct(u32) {
        reserved1: u1 = 0,
        /// Start of frame flag clear This bit is written by software to clear the SOF flag in the LCD_SR register.
        SOFC: enum(u1) {
            /// No effect
            B_0x0 = 0x0,
            /// Clear SOF flag.
            B_0x1 = 0x1,
        },
        reserved3: u1 = 0,
        /// Update display done clear This bit is written by software to clear the UDD flag in the LCD_SR register.
        UDDC: enum(u1) {
            /// No effect
            B_0x0 = 0x0,
            /// Clear UDD flag.
            B_0x1 = 0x1,
        },
        padding: u28 = 0,
    }),
    /// offset: 0x10
    reserved16: [4]u8,
    /// LCD display memory
    /// offset: 0x14
    LCD_RAM0: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x18
    LCD_RAM1: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u12) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u20 = 0,
    }),
    /// LCD display memory
    /// offset: 0x1c
    LCD_RAM2: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x20
    LCD_RAM3: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u12) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u20 = 0,
    }),
    /// LCD display memory
    /// offset: 0x24
    LCD_RAM4: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x28
    LCD_RAM5: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u12) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u20 = 0,
    }),
    /// LCD display memory
    /// offset: 0x2c
    LCD_RAM6: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x30
    LCD_RAM7: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u12) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u20 = 0,
    }),
    /// LCD display memory
    /// offset: 0x34
    LCD_RAM8: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x38
    LCD_RAM9: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u8) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u24 = 0,
    }),
    /// LCD display memory
    /// offset: 0x3c
    LCD_RAM10: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x40
    LCD_RAM11: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u8) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u24 = 0,
    }),
    /// LCD display memory
    /// offset: 0x44
    LCD_RAM12: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x48
    LCD_RAM13: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u8) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u24 = 0,
    }),
    /// LCD display memory
    /// offset: 0x4c
    LCD_RAM14: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u32) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
    }),
    /// LCD display memory
    /// offset: 0x50
    LCD_RAM15: mmio.Mmio(packed struct(u32) {
        /// Each bit corresponds to one pixel of the LCD display.
        SEGMENT_DATA: enum(u8) {
            /// Pixel inactive
            B_0x0 = 0x0,
            /// Pixel active
            B_0x1 = 0x1,
            _,
        },
        padding: u24 = 0,
    }),
};
