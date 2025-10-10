const std = @import("std");
const microzig = @import("microzig");
const gpio = @import("hal/gpio.zig");
const spi = @import("hal/spi.zig");
const mmio = microzig.mmio;

pub const IMURegister = extern struct {
    pub const func_cfg_access: u8 = 0x01;
    pub const pin_ctrl: u8 = 0x02;
    pub const if_cfg: u8 = 0x03;
    pub const reserved_04_06: [3]u8 = .{ 0x04, 0x05, 0x06 };
    pub const fifo_ctrl1: u8 = 0x07;
    pub const fifo_ctrl2: u8 = 0x08;
    pub const fifo_ctrl3: u8 = 0x09;
    pub const fifo_ctrl4: u8 = 0x0A;
    pub const counter_bdr_reg1: u8 = 0x0B;
    pub const counter_bdr_reg2: u8 = 0x0C;
    pub const int1_ctrl: u8 = 0x0D;
    pub const int2_ctrl: u8 = 0x0E;
    pub const who_am_i: u8 = 0x0F;
    pub const ctrl1: u8 = 0x10;
    pub const ctrl2: u8 = 0x11;
    pub const ctrl3: u8 = 0x12;
    pub const ctrl4: u8 = 0x13;
    pub const ctrl5: u8 = 0x14;
    pub const ctrl6: u8 = 0x15;
    pub const ctrl7: u8 = 0x16;
    pub const ctrl8: u8 = 0x17;
    pub const ctrl9: u8 = 0x18;
    pub const ctrl10: u8 = 0x19;
    pub const ctrl_status: u8 = 0x1A;
    pub const fifo_status1: u8 = 0x1B;
    pub const fifo_status2: u8 = 0x1C;
    pub const all_int_src: u8 = 0x1D;
    pub const status_reg: u8 = 0x1E;
    pub const reserved_1f: u8 = 0x1F;
    pub const out_temp_l: u8 = 0x20;
    pub const out_temp_h: u8 = 0x21;
    pub const outx_l_g: u8 = 0x22;
    pub const outx_h_g: u8 = 0x23;
    pub const outy_l_g: u8 = 0x24;
    pub const outy_h_g: u8 = 0x25;
    pub const outz_l_g: u8 = 0x26;
    pub const outz_h_g: u8 = 0x27;
    pub const outz_l_a: u8 = 0x28;
    pub const outz_h_a: u8 = 0x29;
    pub const outy_l_a: u8 = 0x2A;
    pub const outy_h_a: u8 = 0x2B;
    pub const outx_l_a: u8 = 0x2C;
    pub const outx_h_a: u8 = 0x2D;
    pub const reserved_2e_33: [6]u8 = .{
        0x2E, 0x2F, 0x30, 0x31, 0x32, 0x33,
    };
    pub const ui_outz_l_a_dualc: u8 = 0x34;
    pub const ui_outz_h_a_dualc: u8 = 0x35;
    pub const ui_outy_l_a_dualc: u8 = 0x36;
    pub const ui_outy_h_a_dualc: u8 = 0x37;
    pub const ui_outx_l_a_dualc: u8 = 0x38;
    pub const ui_outx_h_a_dualc: u8 = 0x39;
    pub const ah_qvar_out_l: u8 = 0x3A;
    pub const ah_qvar_out_h: u8 = 0x3B;
    pub const reserved_3c_3f: [4]u8 = .{ 0x3C, 0x3D, 0x3E, 0x3F };
    pub const timestamp0: u8 = 0x40;
    pub const timestamp1: u8 = 0x41;
    pub const timestamp2: u8 = 0x42;
    pub const timestamp3: u8 = 0x43;
    pub const reserved_44: u8 = 0x44;
    pub const wake_up_src: u8 = 0x45;
    pub const tap_src: u8 = 0x46;
    pub const d6d_src: u8 = 0x47;
    pub const reserved_48: u8 = 0x48;
    pub const emb_func_status_mainpage: u8 = 0x49;
    pub const fsm_status_mainpage: u8 = 0x4A;
    pub const mlc_status_mainpage: u8 = 0x4B;
    pub const reserved_4c_4e: [3]u8 = .{ 0x4C, 0x4D, 0x4E };
    pub const internal_freq_fine: u8 = 0x4F;
    pub const functions_enable: u8 = 0x50;
    pub const reserved_51_53: [3]u8 = .{ 0x51, 0x52, 0x53 };
    pub const inactivity_dur: u8 = 0x54;
    pub const inactivity_ths: u8 = 0x55;
    pub const tap_cfg0: u8 = 0x56;
    pub const tap_cfg1: u8 = 0x57;
    pub const tap_cfg2: u8 = 0x58;
    pub const tap_ths_6d: u8 = 0x59;
    pub const tap_dur: u8 = 0x5A;
    pub const wake_up_ths: u8 = 0x5B;
    pub const wake_up_dur: u8 = 0x5C;
    pub const free_fall: u8 = 0x5D;
    pub const md1_cfg: u8 = 0x5E;
    pub const md2_cfg: u8 = 0x5F;
    pub const reserved_60_62: [3]u8 = .{ 0x60, 0x61, 0x62 };
    pub const emb_func_cfg: u8 = 0x63;
    pub const reserved_64_6b: [8]u8 = .{
        0x64, 0x65, 0x66, 0x67, 0x68, 0x69, 0x6A, 0x6B,
    };
    pub const tdm_cfg0: u8 = 0x6C;
    pub const tdm_cfg1: u8 = 0x6D;
    pub const tdm_cfg2: u8 = 0x6E;
    pub const reserved_6f_72: [4]u8 = .{ 0x6F, 0x70, 0x71, 0x72 };
    pub const z_ofs_usr: u8 = 0x73;
    pub const y_ofs_usr: u8 = 0x74;
    pub const x_ofs_usr: u8 = 0x75;
    pub const reserved_76_77: [2]u8 = .{ 0x76, 0x77 };
    pub const fifo_data_out_tag: u8 = 0x78;
    pub const fifo_data_out_byte_0: u8 = 0x79;
    pub const fifo_data_out_byte_1: u8 = 0x7A;
    pub const fifo_data_out_byte_2: u8 = 0x7B;
    pub const fifo_data_out_byte_3: u8 = 0x7C;
    pub const fifo_data_out_byte_4: u8 = 0x7D;
    pub const fifo_data_out_byte_5: u8 = 0x7E;
};

const SensorDataValue = enum(u8) {
    x_accel = IMURegister.outx_l_a,
    y_accel = IMURegister.outy_l_a,
    z_accel = IMURegister.outz_l_a,
    x_gyro = IMURegister.outx_l_g,
    y_gyro = IMURegister.outy_l_g,
    z_gyro = IMURegister.outz_l_g,
    temp = IMURegister.out_temp_l,
};

pub const IMU = struct {
    cs: gpio.Pin,
    spi: *spi.SPI,

    pub fn init(spi2: *spi.SPI, cs: gpio.Pin) @This() {
        return .{
            .cs = cs,
            .spi = spi2
        };
    }

    pub fn setup_imu(self: @This()) void {
        self.write_register(@intCast(IMURegister.if_cfg), 0b0000_0001);
        self.write_register(@intCast(IMURegister.ctrl1), 0b0000_0111);
        self.write_register(@intCast(IMURegister.ctrl2), 0b0000_0111);
    }

    pub fn read_sensor_value(self: @This(), sensor_type_value: SensorDataValue) i16 {
        const byte: u8 = @intFromEnum(sensor_type_value) | (1 << 7);
        var buf: [3]u8 = .{byte, 0x00, 0x00};

        self.cs.write(0);
        self.spi.stream_blocking(&buf, &buf);
        self.cs.write(1);
        const low_byte: u16 = @intCast(buf[1]);
        const high_byte: u16 = @intCast(buf[2]);

        return @bitCast(high_byte << 8 | low_byte);
    }

    pub fn read_register(self: @This(), address: u7) u8 {
        const byte: u8 = @as(u8, @intCast(address)) | (1 << 7);
        var buf: [2]u8 = .{byte, 0x00};

        self.cs.write(0);
        self.spi.stream_blocking(&buf, &buf);
        self.cs.write(1);

        return buf[1];
    }

    /// This is wrong atm
    pub fn write_register(self: @This(), address: u7, value: u8) void {
        const byte: u8 = @as(u8, @intCast(address)) & (~@as(u8, (1 << 7)));
        var buf: [2]u8 = .{byte, value};

        self.cs.write(0);
        self.spi.write_blocking(&buf);
        self.cs.write(1);
    }
};
