const std = @import("std");

const DrawFnType = fn (data: *const [3]u8) void;

const Color = enum {
    green, red, both
};

pub const Led_Matrix = struct {
    matrix: [3]u8 = .{0,0,0},
    drawFn: *const DrawFnType,

    pub fn init(drawFn: *const DrawFnType) @This() {
        return .{ .drawFn = drawFn };
    }

    pub fn draw(self: *const @This()) void {
        self.drawFn(&self.matrix);
    }

    pub fn set_pixel(self: *@This(), x: u2, y: u2, color: Color) void {
        switch (color) {
            .green => {
                const key = (@as(u8, y) << 2) | @as(u8, x); // 0..11
                switch (key) {
                    0 => self.matrix[2] |= 1,
                    1 => self.matrix[2] |= 2,
                    2 => self.matrix[2] |= 4,
                    3 => self.matrix[2] |= 8,
                    4 => self.matrix[2] |= 16,
                    5 => self.matrix[2] |= 32,
                    6 => self.matrix[2] |= 64,
                    7 => self.matrix[2] |= 128,
                    8 => self.matrix[1] |= 1,
                    9 => self.matrix[1] |= 2,
                    10 => self.matrix[1] |= 4,
                    11 => self.matrix[1] |= 8,
                    else => {},
                }
            },
            .red => {
                const key = (@as(u8, y) << 2) | @as(u8, x);
                switch (key) {
                    0 => self.matrix[1] |= 16,
                    1 => self.matrix[1] |= 32,
                    2 => self.matrix[1] |= 64,
                    3 => self.matrix[1] |= 128,
                    4 => self.matrix[0] |= 1,
                    5 => self.matrix[0] |= 2,
                    6 => self.matrix[0] |= 4,
                    7 => self.matrix[0] |= 8,
                    8 => self.matrix[0] |= 16,
                    9 => self.matrix[0] |= 32,
                    10 => self.matrix[0] |= 64,
                    11 => self.matrix[0] |= 128,
                    else => {},
                }
            },
            .both => {
                self.set_pixel(x, y, .green);
                self.set_pixel(x, y, .red);
            }
        }
    }
    
    pub fn unset_pixel(self: *@This(), x: u2, y: u2, color: Color) void {
        switch (color) {
            .green => {
                const key = (@as(u8, y) << 2) | @as(u8, x); // 0..11
                switch (key) {
                    0 => self.matrix[2] &= ~@as(u8, 1),
                    1 => self.matrix[2] &= ~@as(u8, 2),
                    2 => self.matrix[2] &= ~@as(u8, 4),
                    3 => self.matrix[2] &= ~@as(u8, 8),
                    4 => self.matrix[2] &= ~@as(u8, 16),
                    5 => self.matrix[2] &= ~@as(u8, 32),
                    6 => self.matrix[2] &= ~@as(u8, 64),
                    7 => self.matrix[2] &= ~@as(u8, 128),
                    8 => self.matrix[1] &= ~@as(u8, 1),
                    9 => self.matrix[1] &= ~@as(u8, 2),
                    10 => self.matrix[1] &= ~@as(u8, 4),
                    11 => self.matrix[1] &= ~@as(u8, 8),
                    else => {},
                }
            },
            .red => {
                const key = (@as(u8, y) << 2) | @as(u8, x);
                switch (key) {
                    0 => self.matrix[1] &= ~@as(u8, 16),
                    1 => self.matrix[1] &= ~@as(u8, 32),
                    2 => self.matrix[1] &= ~@as(u8, 64),
                    3 => self.matrix[1] &= ~@as(u8, 128),
                    4 => self.matrix[0] &= ~@as(u8, 1),
                    5 => self.matrix[0] &= ~@as(u8, 2),
                    6 => self.matrix[0] &= ~@as(u8, 4),
                    7 => self.matrix[0] &= ~@as(u8, 8),
                    8 => self.matrix[0] &= ~@as(u8, 16),
                    9 => self.matrix[0] &= ~@as(u8, 32),
                    10 => self.matrix[0] &= ~@as(u8, 64),
                    11 => self.matrix[0] &= ~@as(u8, 128),
                    else => {},
                }
            },
            .both => {
                self.unset_pixel(x, y, .green);
                self.unset_pixel(x, y, .red);
            }
        }
    }
    
    pub fn toggle(self: *@This(), color: Color) void {
        switch (color) {
            .red => {
                self.matrix[0] ^= 0xff;
                self.matrix[1] ^= 0xf0;
            },
            .green => {
                self.matrix[2] ^= 0xff;
                self.matrix[1] ^= 0x0f;
            },
            .both => {
                self.matrix[0] ^= 0xff;
                self.matrix[1] ^= 0xff;
                self.matrix[2] ^= 0xff;
            }
        }
    }
    
    pub fn fill(self: *@This(), color: Color) void {
        for (0..4) |i| {
            for (0..3) |j| {
                set_pixel(@intCast(i), @intCast(j), self.matrix, color);
            }
        }
    }
    
    pub fn clear(self: *@This()) void {
        @memset(&self.matrix, 0);
    }
};
