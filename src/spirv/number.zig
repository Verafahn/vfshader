//! Context-dependent numeric literals used by SPIR-V instructions such as
//! `OpConstant`.

const std = @import("std");
const Allocator = std.mem.Allocator;

/// A numeric literal whose binary width is determined by the result type of
/// the enclosing instruction.
pub const Number = union(enum) {
    /// An unsigned integer value.
    unsigned: u64,
    /// A signed integer value.
    signed: i64,
    /// A floating-point value.
    float: f64,

    /// Creates a number from any supported Zig numeric value.
    pub inline fn from(value: anytype) Number {
        return switch (@typeInfo(@TypeOf(value))) {
            .comptime_int => if (value < 0) .{ .signed = value } else .{ .unsigned = value },
            .comptime_float => .{ .float = value },
            .int => |info| blk: {
                if (info.bits > 64) @compileError("SPIR-V literals wider than 64 bits are not supported");
                break :blk switch (info.signedness) {
                    .signed => .{ .signed = @intCast(value) },
                    .unsigned => .{ .unsigned = @intCast(value) },
                };
            },
            .float => |info| blk: {
                if (info.bits > 64) @compileError("SPIR-V literals wider than 64 bits are not supported");
                break :blk .{ .float = @floatCast(value) };
            },
            else => @compileError("Expected a numeric value, found '" ++ @typeName(@TypeOf(value)) ++ "'"),
        };
    }

    /// Returns how many 32-bit words the number occupies for `width`.
    pub fn wordCount(self: Number, width: u16) !usize {
        return switch (self) {
            .float => switch (width) {
                16, 32 => 1,
                64 => 2,
                else => error.UnsupportedLiteralWidth,
            },
            .unsigned, .signed => switch (width) {
                0 => error.UnsupportedLiteralWidth,
                1...32 => 1,
                33...64 => 2,
                else => error.UnsupportedLiteralWidth,
            },
        };
    }

    /// Appends the encoded words of the number to `out`.
    pub fn encode(self: Number, width: u16, out: *std.ArrayList(u32), gpa: Allocator) !void {
        switch (self) {
            .float => |value| switch (width) {
                16 => {
                    const half: f16 = @floatCast(value);
                    try out.append(gpa, @as(u16, @bitCast(half)));
                },
                32 => {
                    const single: f32 = @floatCast(value);
                    try out.append(gpa, @bitCast(single));
                },
                64 => {
                    const bits: u64 = @bitCast(value);
                    try out.append(gpa, @truncate(bits));
                    try out.append(gpa, @truncate(bits >> 32));
                },
                else => return error.UnsupportedLiteralWidth,
            },
            .unsigned => |value| switch (width) {
                1...32 => try out.append(gpa, @truncate(value)),
                33...64 => {
                    try out.append(gpa, @truncate(value));
                    try out.append(gpa, @truncate(value >> 32));
                },
                else => return error.UnsupportedLiteralWidth,
            },
            .signed => |value| {
                const bits: u64 = @bitCast(value);
                switch (width) {
                    1...32 => try out.append(gpa, @truncate(bits)),
                    33...64 => {
                        try out.append(gpa, @truncate(bits));
                        try out.append(gpa, @truncate(bits >> 32));
                    },
                    else => return error.UnsupportedLiteralWidth,
                }
            },
        }
    }

    /// Decodes a number from `words` using the binary type information.
    pub fn decode(words: []const u32, width: u16, signedness: std.lang.Signedness) !Number {
        if (words.len == 0) return error.UnexpectedEndOfStream;
        switch (width) {
            1...32 => {
                const word = words[0];
                return switch (signedness) {
                    .unsigned => .{ .unsigned = word },
                    .signed => .{ .signed = signExtend32(word, width) },
                };
            },
            33...64 => {
                if (words.len < 2) return error.UnexpectedEndOfStream;
                const bits = @as(u64, words[0]) | (@as(u64, words[1]) << 32);
                return switch (signedness) {
                    .unsigned => .{ .unsigned = truncateToWidth(bits, width) },
                    .signed => .{ .signed = signExtend64(bits, width) },
                };
            },
            else => return error.UnsupportedLiteralWidth,
        }
    }

    /// Formats the literal as SPIR-V assembly text.
    pub fn format(self: Number, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        switch (self) {
            .unsigned => |value| try writer.print("{d}", .{value}),
            .signed => |value| try writer.print("{d}", .{value}),
            .float => |value| try writer.print("{d}", .{value}),
        }
    }
};

fn truncateToWidth(value: u64, width: u16) u64 {
    if (width >= 64) return value;
    const mask = (@as(u64, 1) << @intCast(width)) - 1;
    return value & mask;
}

fn signExtend32(value: u32, width: u16) i64 {
    if (width >= 32) return @as(i32, @bitCast(value));
    const shift: u5 = @intCast(32 - width);
    const shifted: u32 = value << shift;
    return @as(i32, @bitCast(shifted)) >> shift;
}

fn signExtend64(value: u64, width: u16) i64 {
    if (width >= 64) return @bitCast(value);
    const shift: u6 = @intCast(64 - width);
    const shifted: u64 = value << shift;
    return @as(i64, @bitCast(shifted)) >> shift;
}
