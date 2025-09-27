const std = @import("std");
const microzig = @import("microzig");
const regs = microzig.chip.peripherals;
const rcc = @import("hal/rcc.zig");
const uart = @import("hal/uart.zig");
const power = @import("hal/power.zig");
const gpio = @import("hal/gpio.zig");
const pins = @import("hal/pins.zig");
const spi = @import("hal/spi.zig");
const snake = @import("snake.zig");
const led_matrix = @import("led_matrix.zig");

fn delay() void {
    var i: u32 = 0;
    while (i < 80_000) : (i += 1) {
        asm volatile ("nop");
    }
}

var spi2: ?spi.SPI = null;
var matrix: led_matrix.Led_Matrix = undefined;
var latch: gpio.Pin = undefined;

var buf: [0]u8 = undefined;

pub const microzig_options = microzig.Options{
    .logFn = uart.log,
};

fn wait_and_poll_buttons(pin: anytype, ticks: usize) void {
    var k: usize = 0;
    while (k < ticks) : (k += 1) {
        if (pin.btn_l.read() == 0) {
            snake.set_dir(-1, 0);
        } else if (pin.btn_r.read() == 0) {
            snake.set_dir(1, 0);
        } else if (pin.btn_down.read() == 0) {
            snake.set_dir(0, -1);
        } else if (pin.btn_up.read() == 0) {
            snake.set_dir(0, 1);
        }

        for (0..1000) |_| asm volatile("nop");
    }
}

fn draw(data: *const [3]u8) void {
    if (spi2) |*s| {
        s.writer().writeAll(data) catch @panic("draw failed");
    }
    for (0..200) |_| asm volatile("nop");
    latch.write(1);
    for (0..1000) |_| asm volatile("nop");
    latch.write(0);
}

pub fn main() !void {
    power.apply(.{
        .deepsleep_mode = .stop0,
        .low_power_mode = true
    });
    // Clocks for UART2
    rcc.enable_clock(.USART2);
    rcc.enable_clock(.SPI2);

    const pin = pins.GlobalConfiguration.apply(.{
        .GPIOA = .{ 
            .PIN5 = .{ .mode = .output, .name = "led" }, 
            .PIN4 = .{ .mode = .analog, .pull = .none, .name = "poti" }
        },
        .GPIOB = .{ 
            .PIN0 = .{ .mode = .input, .pull = .up, .name = "btn_l" },
            .PIN6 =  .{ .mode = .output, .name = "led_l" },
            .PIN11 =  .{ .mode = .output, .name = "latch" },
            .PIN13 = .{ .mode = .alternate, .name = "sclk" }
        },
        .GPIOC = .{ 
            .PIN7 = .{ .mode = .output, .name = "led_r" },
            .PIN13 = .{ .mode = .input, .pull = .up, .name = "btn_up" },
            .PIN1 = .{ .mode = .input, .pull = .up, .name = "btn_r" },
            .PIN9 = .{ .mode = .input, .pull = .up, .name = "btn_down" },
            .PIN3 = .{ .mode = .alternate, .name = "mosi" }
        },
        .GPIOH = .{
            .PIN0 = .{ .mode =  .input, .pull = .up, .name = "btn_enter"}
        }
    });
    latch = pin.latch.raw_pin();

    pin.mosi.raw_pin().set_alternate(5);
    pin.sclk.raw_pin().set_alternate(5);

    spi2 = spi.SPI.init(&.{});
    spi2.?.apply(.{});

    // Setup the global logger
    var uart_writer = uart.UartWriter.init(&buf, 4_000_000, 9600);
    uart.init_logger(&uart_writer);

    matrix = led_matrix.Led_Matrix.init(&draw);

    std.log.info("Starting snake game", .{});
    pin.latch.write(0);

    snake.init();

    while (snake.alive) {
        wait_and_poll_buttons(pin, 300);
        if (!snake.tick()) {
            if (snake.win) {
                std.log.info("Game won", .{});
                matrix.clear();
                while (true) {
                    matrix.toggle(.green);
                    matrix.draw();
                    delay();
                }
            } else {
                std.log.info("Game lost", .{});
                matrix.clear();
                while (true) {
                    matrix.toggle(.red);
                    matrix.draw();
                    delay();
                }
            }
        }
        matrix.clear();

        matrix.set_pixel(@intCast(snake.apple.x), @intCast(snake.apple.y), .red);

        var i: usize = 0;
        while (i < snake.snake_len) : (i += 1) {
            matrix.set_pixel(@intCast(snake.snake[i].x), @intCast(snake.snake[i].y), .green);
        }

        matrix.draw();
    }
}
