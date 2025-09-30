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
const umm = @import("umm_allocator.zig");

fn busy_wait(cycles: usize) void {
    var i: usize = 0;
    while (i < cycles) : (i += 1) {
        asm volatile("nop");
    }
}

const GameMode = enum {
    snake, poti
};

var heap_buf: []u8 = @as([*]u8, @ptrFromInt(0x2000_0000))[0..4096];

var spi2: ?spi.SPI = null;
var matrix: led_matrix.Led_Matrix = undefined;
var latch: gpio.Pin = undefined;
var game_mode: GameMode = .snake;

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

        busy_wait(1000);
    }
}

fn draw(data: *const [3]u8) void {
    if (spi2) |*s| {
        s.writer().writeAll(data) catch @panic("draw failed");
    }
    busy_wait(200);
    latch.write(1);
    busy_wait(1000);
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
        wait_and_poll_buttons(pin, 300);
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
                    wait_and_poll_buttons(pin, 80);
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
                    wait_and_poll_buttons(pin, 80);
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

fn adc_init_ch9() void {
    // 1) Clocks
    regs.RCC.AHB2ENR.modify(.{ .ADCEN = 1 });
    // Kernel clock: MSI (safe on L4); you can also use 0b10 (SYSCLK)
    regs.RCC.CCIPR.modify(.{ .ADCSEL = 0b11 });

    const adc = regs.ADC1;

    // 2) Exit deep power-down + regulator on
    adc.CR.modify(.{ .DEEPPWD = 0 });
    adc.CR.modify(.{ .ADVREGEN = 1 });
    busy_wait(30000); // >=20us

    // 3) Ensure disabled
    if (adc.CR.read().ADEN == 1) {
        adc.CR.modify(.{ .ADDIS = 1 });
        while (adc.CR.read().ADEN == 1) {}
    }

    // 4) Clear all flags
    adc.ISR.raw = 0xFFFF_FFFF;

    // 5) Common control: asynchronous clock + prescaler DIV6 (HAL: ADC_CLOCK_ASYNC_DIV6)
    regs.ADC_Common.CCR.modify(.{
        .CKMODE = 0b00,           // async mode
        .PRESC = 0b0011,  // divide async kernel clock by 6
    });

    // 6) Calibrate (single-ended) while disabled
    adc.CR.modify(.{ .ADCALDIF = 0 });
    adc.CR.modify(.{ .ADCAL = 1 });
    while (adc.CR.read().ADCAL == 1) {}
    busy_wait(300); // >= 4 ADC cycles

    // 7) Configure the regular sequence: 1 conversion, SQ1=chan
    adc.SQR1.modify(.{ .L = 0, .SQ1 = 9 });

    // 8) Sampling time (HAL uses 640.5 cycles => 0b111)
    adc.SMPR1.modify(.{ .SMP9 = 0b111 });

    // 9) CFGR per HAL
    adc.CFGR.modify(.{
        .RES = 0b00,     // 12-bit
        .ALIGN = 0,      // right
        .CONT = 1,       // continuous
        .EXTEN = 0,      // software trigger
        .OVRMOD = 1,     // overwrite (like HAL ADC_OVR_DATA_OVERWRITTEN)
        .DMAEN = 0,
        .DMACFG = 0,
    });

    // 10) Clear ADRDY then enable
    adc.ISR.modify(.{ .ADRDY = 1 });
    adc.CR.modify(.{ .ADEN = 1 });

    // 11) Wait ready
    while (adc.ISR.read().ADRDY == 0) {}

    // 12) Start continuous conversions
    adc.CR.modify(.{ .ADSTART = 1 });
}

fn adc_read_poti() u16 {
    const adc = regs.ADC1;

    while (adc.ISR.read().EOC == 0) {}
    return @intCast(adc.DR.raw & 0x0FFF);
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
        wait_and_poll_buttons(pin, 100);
        if (switch_game_mode(.poti)) {
            break;
        }
        const val = adc_read_poti();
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

    var umm_alloc = umm.UmmAllocator(.{.debug_logging = true, .block_body_size = 32}).init(heap_buf) catch @panic("unable to init");
    defer umm_alloc.deinit();
    const allocator: std.mem.Allocator = umm_alloc.allocator();
    const arr = allocator.alloc(u32, 20) catch @panic("alloc failed");
    std.log.info("{any}", .{arr});
    allocator.free(arr);


    matrix = led_matrix.Led_Matrix.init(&draw);

    adc_init_ch9();

    while (true) {
        switch (game_mode) {
            .snake => snake_loop(pin),
            .poti => poti_loop(pin)
        }
        busy_wait(500_000);
    }

}
