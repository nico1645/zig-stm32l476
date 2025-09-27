const std = @import("std");

pub const WIDTH: usize = 4;
pub const HEIGHT: usize = 3;
const MAX_CELLS = WIDTH * HEIGHT;

pub const Pos = struct {
    x: u8,
    y: u8,
};


pub var snake: [MAX_CELLS]Pos = undefined;
pub var snake_len: usize = 0;
pub var win: bool = false;
var dir_x: i8 = 1;
var dir_y: i8 = 0;
pub var apple: Pos = .{ .x = 0, .y = 0 };
pub var alive: bool = false;

pub fn init() void {
    snake_len = 2;
    snake[0] = Pos{ .x = 1, .y = 0 };
    snake[1] = Pos{ .x = 0, .y = 0 };
    dir_x = 1;
    dir_y = 0;
    alive = true;
    win = false;
    placeApple();
}

pub fn set_dir(dx: i8, dy: i8) void {
    if (snake_len > 1) {
        if (dx == -dir_x and dy == -dir_y) return;
    }
    dir_x = dx;
    dir_y = dy;
}

pub fn tick() bool {
    if (!alive) return false;
    if (snake_len == 12) {
        win = true;
    }

    const head = snake[0];

    // compute new head with wrap-around
    var nx_i = @as(i32, @intCast(head.x)) + @as(i32, @intCast(dir_x));
    var ny_i = @as(i32, @intCast(head.y)) + @as(i32, @intCast(dir_y));

    // wrap
    nx_i = @rem((@rem(nx_i, @as(i32, @intCast(WIDTH))) + @as(i32, @intCast(WIDTH))), @as(i32, @intCast(WIDTH)));
    ny_i = @rem((@rem(ny_i, @as(i32, @intCast(HEIGHT))) + @as(i32, @intCast(HEIGHT))), @as(i32, @intCast(HEIGHT)));

    const new_head = Pos{ .x = @intCast(nx_i), .y = @intCast(ny_i) };

    var i: usize = 0;
    while (i < snake_len) : (i += 1) {
        if (snake[i].x == new_head.x and snake[i].y == new_head.y) {
            alive = false;
            return false;
        }
    }

    const ate = (new_head.x == apple.x and new_head.y == apple.y);
    if (ate) {
        if (snake_len < MAX_CELLS) {
            snake[snake_len] = snake[snake_len - 1];
            snake_len += 1;
        } else {
            alive = true;
            placeApple();
        }
    }
    if (snake_len > 1) {
        var k: isize = @as(isize, @intCast(snake_len)) - 1;
        while (k > 0) : (k -= 1) {
            snake[@intCast(k)] = snake[@intCast(k - 1)];
        }
    }
    snake[0] = new_head;

    if (ate) {
        placeApple();
    }

    return true;
}

fn placeApple() void {
    var found = false;
    var x: usize = 0;
    while (x < WIDTH and !found) : (x += 1) {
        var y: usize = 0;
        while (y < HEIGHT and !found) : (y += 1) {
            var occ = false;
            var i: usize = 0;
            while (i < snake_len) : (i += 1) {
                if (snake[i].x == @as(u8, @intCast(x)) and snake[i].y == @as(u8, @intCast(y))) {
                    occ = true;
                    break;
                }
            }
            if (!occ) {
                apple = Pos{ .x = @as(u8, @intCast(x)), .y = @as(u8, @intCast(y)) };
                found = true;
            }
        }
    }
}
