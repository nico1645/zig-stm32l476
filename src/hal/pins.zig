const std = @import("std");
const assert = std.debug.assert;
const comptimePrint = std.fmt.comptimePrint;
const StructField = std.builtin.Type.StructField;

const rcc = @import("rcc.zig");
const gpio = @import("gpio.zig");

pub const Pin = enum {
    PIN0,
    PIN1,
    PIN2,
    PIN3,
    PIN4,
    PIN5,
    PIN6,
    PIN7,
    PIN8,
    PIN9,
    PIN10,
    PIN11,
    PIN12,
    PIN13,
    PIN14,
    PIN15,
    pub const Configuration = struct {
        name: ?[:0]const u8 = null,
        // function: Function = .SIO,
        mode: ?gpio.Mode = null,
        speed: ?gpio.Speed = null,
        pull: ?gpio.Pull = null,
        // input/output enable
        // schmitt trigger
        // hysteresis

        pub fn get_mode(comptime config: Configuration) gpio.Mode {
            return if (config.mode) |mode|
                mode
            else
                @panic("TODO");
        }
    };
};

pub fn GPIO(comptime port: u3, comptime num: u4, comptime mode: gpio.Mode) type {
    return switch (mode) {
        .input => struct {
            const pin = gpio.Pin.get_pin(@enumFromInt(port), num);

            pub inline fn raw_pin(self: @This()) gpio.Pin {
                _ = self;
                return pin;
            }

            pub inline fn read(self: @This()) u1 {
                _ = self;
                return pin.read();
            }
        },
        .output => struct {
            const pin = gpio.Pin.get_pin(@enumFromInt(port), num);

            pub inline fn raw_pin(self: @This()) gpio.Pin {
                _ = self;
                return pin;
            }

            pub inline fn write(self: @This(), value: u1) void {
                _ = self;
                pin.write(value);
            }

            pub inline fn toggle(self: @This()) void {
                _ = self;
                pin.toggle();
            }
        },
        .alternate => struct {
            const pin = gpio.Pin.get_pin(@enumFromInt(port), num);

            pub inline fn raw_pin(self: @This()) gpio.Pin {
                _ = self;
                return pin;
            }

            pub inline fn write(self: @This(), value: u1) void {
                _ = self;
                pin.write(value);
            }

            pub inline fn read(self: @This()) u1 {
                _ = self;
                return pin.read();
            }
        },
        .analog => struct {
            pub const pin = gpio.Pin.get_pin(@enumFromInt(port), num);

            pub inline fn raw_pin(self: @This()) gpio.Pin {
                _ = self;
                return pin;
            }

            pub inline fn write(self: @This(), value: u1) void {
                _ = self;
                pin.write(value);
            }

            pub inline fn read(self: @This()) u1 {
                _ = self;
                return pin.read();
            }
        },
    };
}

pub fn Pins(comptime config: GlobalConfiguration) type {
    comptime {
        var fields: []const StructField = &.{};
        for (@typeInfo(GlobalConfiguration).@"struct".fields) |port_field| {
            if (@field(config, port_field.name)) |port_config| {
                for (@typeInfo(Port.Configuration).@"struct".fields) |field| {
                    if (@field(port_config, field.name)) |pin_config| {
                        var pin_field = StructField{
                            .is_comptime = false,
                            .default_value_ptr = null,

                            // initialized below:
                            .name = undefined,
                            .type = undefined,
                            .alignment = undefined,
                        };

                        pin_field.name = pin_config.name orelse field.name;
                        pin_field.type = GPIO(@intFromEnum(@field(Port, port_field.name)), @intFromEnum(@field(Pin, field.name)), pin_config.mode orelse .{ .input = .{.floating} });
                        pin_field.alignment = @alignOf(field.type);

                        fields = fields ++ &[_]StructField{pin_field};
                    }
                }
            }
        }

        return @Type(.{
            .@"struct" = .{
                .layout = .auto,
                .is_tuple = false,
                .fields = fields,
                .decls = &.{},
            },
        });
    }
}

pub const Port = enum {
    GPIOA,
    GPIOB,
    GPIOC,
    GPIOD,
    GPIOE,
    GPIOF,
    GPIOG,
    GPIOH,
    pub const Configuration = struct {
        PIN0: ?Pin.Configuration = null,
        PIN1: ?Pin.Configuration = null,
        PIN2: ?Pin.Configuration = null,
        PIN3: ?Pin.Configuration = null,
        PIN4: ?Pin.Configuration = null,
        PIN5: ?Pin.Configuration = null,
        PIN6: ?Pin.Configuration = null,
        PIN7: ?Pin.Configuration = null,
        PIN8: ?Pin.Configuration = null,
        PIN9: ?Pin.Configuration = null,
        PIN10: ?Pin.Configuration = null,
        PIN11: ?Pin.Configuration = null,
        PIN12: ?Pin.Configuration = null,
        PIN13: ?Pin.Configuration = null,
        PIN14: ?Pin.Configuration = null,
        PIN15: ?Pin.Configuration = null,

        comptime {
            const pin_field_count = @typeInfo(Pin).@"enum".fields.len;
            const config_field_count = @typeInfo(Configuration).@"struct".fields.len;
            if (pin_field_count != config_field_count)
                @compileError(comptimePrint("{} {}", .{ pin_field_count, config_field_count }));
        }
    };
};

pub const GlobalConfiguration = struct {
    GPIOA: ?Port.Configuration = null,
    GPIOB: ?Port.Configuration = null,
    GPIOC: ?Port.Configuration = null,
    GPIOD: ?Port.Configuration = null,
    GPIOE: ?Port.Configuration = null,
    GPIOF: ?Port.Configuration = null,
    GPIOG: ?Port.Configuration = null,
    GPIOH: ?Port.Configuration = null,

    comptime {
        const port_field_count = @typeInfo(Port).@"enum".fields.len;
        const config_field_count = @typeInfo(GlobalConfiguration).@"struct".fields.len;
        if (port_field_count != config_field_count)
            @compileError(comptimePrint("{} {}", .{ port_field_count, config_field_count }));
    }

    pub fn apply(comptime config: GlobalConfiguration) Pins(config) {
        inline for (@typeInfo(GlobalConfiguration).@"struct".fields) |port_field| {
            if (@field(config, port_field.name)) |port_config| {
                comptime var input_gpios: u16 = 0;
                comptime var output_gpios: u16 = 0;
                comptime var alternate_gpios: u16 = 0;
                comptime var analog_gpios: u16 = 0;
                comptime {
                    for (@typeInfo(Port.Configuration).@"struct".fields) |field|
                        if (@field(port_config, field.name)) |pin_config| {
                            const gpio_num = @intFromEnum(@field(Pin, field.name));

                            switch (pin_config.get_mode()) {
                                .input => input_gpios |= 1 << gpio_num,
                                .output => output_gpios |= 1 << gpio_num,
                                .alternate => alternate_gpios |= 1 << gpio_num,
                                .analog => analog_gpios |= 1 << gpio_num,

                            }
                        };
                }

                // TODO: ensure only one instance of an input function exists
                const used_gpios = comptime input_gpios | output_gpios | alternate_gpios | analog_gpios;

                if (used_gpios != 0) {
                    switch (port_field.name[4]) {
                        'A' => rcc.enable_clock(.GPIOA),
                        'B' => rcc.enable_clock(.GPIOB),
                        'C' => rcc.enable_clock(.GPIOC),
                        'D' => rcc.enable_clock(.GPIOD),
                        'E' => rcc.enable_clock(.GPIOE),
                        'F' => rcc.enable_clock(.GPIOF),
                        'G' => rcc.enable_clock(.GPIOG),
                        'H' => rcc.enable_clock(.GPIOH),
                        else => @panic("Passed invalid Port"),
                    }
                }

                inline for (@typeInfo(Port.Configuration).@"struct".fields) |field| {
                    if (@field(port_config, field.name)) |pin_config| {
                        const port = @intFromEnum(@field(Port, port_field.name));
                        var pin = gpio.Pin.get_pin(@enumFromInt(port), @intFromEnum(@field(Pin, field.name)));
                        pin.set_mode(pin_config.mode.?);
                    }
                }

                if ((input_gpios != 0) or (alternate_gpios != 0)) {
                    inline for (@typeInfo(Port.Configuration).@"struct".fields) |field|
                        if (@field(port_config, field.name)) |pin_config| {
                            const port = @intFromEnum(@field(Port, port_field.name));
                            var pin = gpio.Pin.get_pin(@enumFromInt(port), @intFromEnum(@field(Pin, field.name)));
                            const pull = pin_config.pull orelse continue;
                            if (comptime pin_config.get_mode() == .output)
                                @compileError("Output pins cannot have pull up/down enabled");

                            pin.set_pull(pull);
                        };
                }
            }
        }

        // fields in the Pins(config) type should be zero sized, so we just
        // default build them all (wasn't sure how to do that cleanly in
        // `Pins()`
        var ret: Pins(config) = undefined;
        inline for (@typeInfo(Pins(config)).@"struct".fields) |field| {
            if (field.default_value_ptr) |default_value_ptr| {
                @field(ret, field.name) = @as(*const field.field_type, @ptrCast(default_value_ptr)).*;
            } else {
                @field(ret, field.name) = .{};
            }
        }
        return ret;
        // validate selected function
    }
};
