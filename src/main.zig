const std = @import("std");
const microzig = @import("microzig");
const regs = microzig.chip.peripherals;
const rcc = @import("hal/rcc.zig");
const uart = @import("hal/uart.zig");
const power = @import("hal/power.zig");
const gpio = @import("hal/gpio.zig");
const pins = @import("hal/pins.zig");
const spi = @import("hal/spi.zig");
const adc_p = @import("hal/adc.zig");
const snake = @import("snake.zig");
const led_matrix = @import("led_matrix.zig");
const umm = @import("umm_allocator.zig");
const timer = @import("hal/timer.zig");

const GameMode = enum {
    snake, poti
};

var heap_buf: []u8 = @as([*]u8, @ptrFromInt(0x2000_0000))[0..4096];

var spi2: ?spi.SPI = null;
var matrix: led_matrix.Led_Matrix = undefined;
var latch: gpio.Pin = undefined;
var game_mode: GameMode = .snake;
const adc_s = adc_p.ADC.init();

var buf_r: [64]u8 = undefined;
var buf_w: [0]u8 = undefined;

pub const microzig_options = microzig.Options{
    .log_level = .debug,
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

        if (pin.btn_enter.read() == 0) {
            switch (game_mode) {
                .snake => game_mode = .poti,
                .poti => game_mode = .snake
            }
        }

        timer.sleep_micros_busy(100);
    }
}

fn draw(data: *const [3]u8) void {
    if (spi2) |*s| {
        s.writer().writeAll(data) catch @panic("draw failed");
    }
    timer.sleep_micros_busy(5);
    latch.write(1);
    timer.sleep_micros_busy(100);
    latch.write(0);
}

fn switch_game_mode(mode: GameMode) bool {
    if (mode != game_mode) {
        return true;
    } else {
        return false;
    }
}

fn snake_loop(pin: anytype) void {
    snake.init();
    std.log.info("Starting snake game", .{});
    outer: while (snake.alive) {
        wait_and_poll_buttons(pin, 3000);
        if (switch_game_mode(.snake)) {
            std.log.info("Switching game mode...", .{});
            break;
        }
        if (!snake.tick()) {
            if (snake.win) {
                std.log.info("Game won", .{});
                matrix.clear();
                while (true) {
                    if (switch_game_mode(.snake)) {
                        break :outer;
                    }
                    matrix.toggle(.green);
                    matrix.draw();
                    wait_and_poll_buttons(pin, 1000);
                }
            } else {
                std.log.info("Game lost", .{});
                matrix.clear();
                while (true) {
                    if (switch_game_mode(.snake)) {
                        break :outer;
                    }
                    matrix.toggle(.red);
                    matrix.draw();
                    wait_and_poll_buttons(pin, 1000);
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

fn scale_to_leds(val: u16) usize {
    const extended: u32 = val;
    const numerator: u32 = extended * 12 + 2048;
    const leds: u32 = numerator / 4096;

    return if (leds > 12) 12 else @as(usize, @intCast(leds));
}

fn poti_loop(pin: anytype) void {
    std.log.info("Starting poti...", .{});
    while (true) {
        wait_and_poll_buttons(pin, 800);
        if (switch_game_mode(.poti)) {
            break;
        }
        const val = adc_s.read_single_channel(9) catch @panic("error reading adc");
        const number_of_leds = scale_to_leds(val);
        
        matrix.clear();
        for (0..number_of_leds) |i| {
            const x: u2 = @as(u2, @intCast(i % 4));
            const y: u2 = @as(u2, @intCast(i / 4));
            matrix.set_pixel(x, y, .both);
        }
        matrix.draw();
    }
}

pub fn main() !void {
    power.apply(.{
        .deepsleep_mode = .stop0,
        .low_power_mode = false
    });
    // Clocks for UART2
    rcc.enable_clock(.USART2);
    rcc.enable_clock(.SPI2);
    rcc.enable_clock(.ADC);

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
    latch.write(0);

    pin.mosi.raw_pin().set_alternate(5);
    pin.sclk.raw_pin().set_alternate(5);

    spi2 = spi.SPI.init(&.{});
    spi2.?.apply(.{});

    // Setup the global logger
    var uart_s = uart.Uart.init(&buf_w, &buf_r, 4_000_000, 115200);
    uart.init_logger(uart_s.writer());

    timer.tim2_init();

    var umm_alloc = umm.UmmAllocator(.{.debug_logging = true, .block_body_size = 32}).init(heap_buf) catch @panic("unable to init");
    defer umm_alloc.deinit();
    const allocator: std.mem.Allocator = umm_alloc.allocator();
    const arr = allocator.alloc(u32, 20) catch @panic("alloc failed");
    std.log.info("{any}", .{arr});
    allocator.free(arr);


    matrix = led_matrix.Led_Matrix.init(&draw);

    adc_s.enable(.{});
    adc_s.set_channel_sample_rate(9, .rate_7);

    while (true) {
        switch (game_mode) {
            .snake => snake_loop(pin),
            .poti => poti_loop(pin)
        }
        timer.sleep_millis_busy(100);
    }

}
