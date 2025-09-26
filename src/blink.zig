const std = @import("std");
const microzig = @import("microzig");
const chip = microzig.chip;
const regs = chip.peripherals;
const rcc = @import("hal/rcc.zig");
const uart = @import("hal/uart.zig");
const power = @import("hal/power.zig");
const gpio = @import("hal/gpio.zig");
const pins = @import("hal/pins.zig");

fn delay() void {
    var i: u32 = 0;
    while (i < 50_000) {
        asm volatile ("nop");
        i += 1;
    }
}

var buf: [0]u8 = undefined;

pub const microzig_options = microzig.Options{
    .logFn = uart.log,
};

pub fn main() !void {
    rcc.enable_clock(.USART2);
    rcc.enable_clock(.GPIOA);
    rcc.enable_clock(.GPIOB);
    rcc.enable_clock(.GPIOC);
    rcc.enable_clock(.GPIOH);

    // Setup the global logger
    var uart_writer = uart.UartWriter.init(&buf, 4_000_000, 9600);
    uart.init_logger(&uart_writer);
    _ = uart_writer.writer();

    const pin = pins.GlobalConfiguration.apply(.{
        .GPIOA = .{ 
            .PIN5 = .{ .mode = .output, .name = "led" }, 
            .PIN4 = .{ .mode = .analog, .pull = .none, .name = "poti" }
        },
        .GPIOB = .{ 
            .PIN0 = .{ .mode = .input, .pull = .up, .name = "btn_l" },
            .PIN6 =  .{ .mode = .output, .name = "led_l" }
        },
        .GPIOC = .{ 
            .PIN7 = .{ .mode = .output, .name = "led_r" },
            .PIN13 = .{ .mode = .input, .pull = .up, .name = "btn_up" },
            .PIN1 = .{ .mode = .input, .pull = .up, .name = "btn_r" },
            .PIN9 = .{ .mode = .input, .pull = .up, .name = "btn_down" },
        },
        .GPIOH = .{
            .PIN0 = .{ .mode =  .input, .pull = .up, .name = "btn_enter"}
        }
    });

    pin.led_l.toggle();

    while (true) {
        pin.led_l.toggle();
        pin.led_r.toggle();
        pin.led.toggle();
        delay();

        std.log.info("Left: {}, Right: {}, Up: {}, Down: {}, Enter: {}", .{pin.btn_l.read(), pin.btn_r.read(), pin.btn_down.read(), pin.btn_down.read(), pin.btn_enter.read()});

        pin.led_l.toggle();
        pin.led_r.toggle();
        pin.led.toggle();
        delay();
    }
}
