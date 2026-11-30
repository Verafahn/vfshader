//! Normalization helpers used by generated symbolic SPIR-V constructors.

const operand_types = @import("operand_types.zig");
const number_mod = @import("number.zig");

const Id = operand_types.Id;
const Number = number_mod.Number;

/// Normalizes a Zig enum literal or enum value into an [`Id`].
pub inline fn id(comptime value: anytype) Id {
    const T = @TypeOf(value);
    return switch (@typeInfo(T)) {
        .enum_literal => .{ .name = @tagName(value) },
        .@"enum" => .{ .name = @tagName(value) },
        .@"union" => if (T == Id) value else @compileError("Expected an enum literal or an Id, found '" ++ @typeName(T) ++ "'"),
        else => @compileError("Expected an enum literal or an Id, found '" ++ @typeName(T) ++ "'"),
    };
}

/// Normalizes a Zig enum literal, enum value, or `null` into an optional [`Id`].
pub inline fn optId(comptime value: anytype) ?Id {
    if (isNull(value)) return null;
    return id(value);
}

/// Returns whether a comptime value is the `null` literal.
pub inline fn isNull(comptime value: anytype) bool {
    return @TypeOf(value) == @TypeOf(null);
}

/// Normalizes a single value or a tuple of values into a slice of [`Id`].
pub inline fn idSlice(comptime values: anytype) []const Id {
    const T = @TypeOf(values);
    if (T == Id) return &.{values};
    switch (@typeInfo(T)) {
        .enum_literal, .@"enum" => return &.{id(values)},
        .pointer => return values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]Id = undefined;
                    for (info.field_types, 0..) |_, index| {
                        result[index] = id(values[index]);
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of enum literals, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a single unsigned integer or a tuple of unsigned integers into a
/// slice of `u32`.
pub inline fn u32Slice(comptime values: anytype) []const u32 {
    const T = @TypeOf(values);
    switch (@typeInfo(T)) {
        .comptime_int, .int => return &.{@intCast(values)},
        .pointer => return values,
        .array => return &values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]u32 = undefined;
                    for (info.field_types, 0..) |_, index| {
                        result[index] = @intCast(values[index]);
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of integer literals, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a single enum literal or a tuple of enum values into a slice of
/// `E`.
pub inline fn enumSlice(comptime E: type, comptime values: anytype) []const E {
    const T = @TypeOf(values);
    switch (@typeInfo(T)) {
        .enum_literal => return &.{@field(E, @tagName(values))},
        .@"enum" => return &.{@fromBackingInt(@intCast(@backingInt(values)))},
        .pointer => return values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]E = undefined;
                    for (info.field_types, 0..) |_, index| {
                        const item = values[index];
                        result[index] = switch (@typeInfo(@TypeOf(item))) {
                            .enum_literal => @field(E, @tagName(item)),
                            .@"enum" => @fromBackingInt(@intCast(@backingInt(item))),
                            else => @compileError("Expected an enum literal, found '" ++ @typeName(@TypeOf(item)) ++ "'"),
                        };
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of enum literals, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a value into an optional parameterized bit-enum value.
pub inline fn optBit(comptime E: type, value: anytype) ?E {
    if (isNull(value)) return null;
    return E.fromAny(value);
}

/// Converts any supported numeric value into a [`Number`].
pub inline fn number(value: anytype) Number {
    return Number.from(value);
}

/// Normalizes a tuple of `(integer, id)` tuples into a pair slice.
pub inline fn pairLiteralIdSlice(comptime values: anytype) []const operand_types.PairLiteralIntegerIdRef {
    const T = @TypeOf(values);
    if (T == operand_types.PairLiteralIntegerIdRef) return &.{values};
    switch (@typeInfo(T)) {
        .pointer => return values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]operand_types.PairLiteralIntegerIdRef = undefined;
                    for (info.field_types, 0..) |_, index| {
                        result[index] = pairLiteralId(values[index]);
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of pairs, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a tuple of `(id, integer)` tuples into a pair slice.
pub inline fn pairIdLiteralSlice(comptime values: anytype) []const operand_types.PairIdRefLiteralInteger {
    const T = @TypeOf(values);
    if (T == operand_types.PairIdRefLiteralInteger) return &.{values};
    switch (@typeInfo(T)) {
        .pointer => return values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]operand_types.PairIdRefLiteralInteger = undefined;
                    for (info.field_types, 0..) |_, index| {
                        result[index] = pairIdLiteral(values[index]);
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of pairs, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a tuple of `(id, id)` tuples into a pair slice.
pub inline fn pairIdIdSlice(comptime values: anytype) []const operand_types.PairIdRefIdRef {
    const T = @TypeOf(values);
    if (T == operand_types.PairIdRefIdRef) return &.{values};
    switch (@typeInfo(T)) {
        .pointer => return values,
        .@"struct" => |info| {
            if (info.field_types.len == 0) return &.{};
            if (info.is_tuple) {
                const array = comptime blk: {
                    var result: [info.field_types.len]operand_types.PairIdRefIdRef = undefined;
                    for (info.field_types, 0..) |_, index| {
                        result[index] = pairIdId(values[index]);
                    }
                    break :blk result;
                };
                return &array;
            }
        },
        else => {},
    }
    @compileError("Expected a tuple of pairs, found '" ++ @typeName(T) ++ "'");
}

/// Normalizes a tuple into [`operand_types.PairLiteralIntegerIdRef`].
pub inline fn pairLiteralId(comptime value: anytype) operand_types.PairLiteralIntegerIdRef {
    const T = @TypeOf(value);
    if (T == operand_types.PairLiteralIntegerIdRef) return value;
    return .{
        .literal = @intCast(value[0]),
        .id = id(value[1]),
    };
}

/// Normalizes a tuple into [`operand_types.PairIdRefLiteralInteger`].
pub inline fn pairIdLiteral(comptime value: anytype) operand_types.PairIdRefLiteralInteger {
    const T = @TypeOf(value);
    if (T == operand_types.PairIdRefLiteralInteger) return value;
    return .{
        .id = id(value[0]),
        .literal = @intCast(value[1]),
    };
}

/// Normalizes a tuple into [`operand_types.PairIdRefIdRef`].
pub inline fn pairIdId(comptime value: anytype) operand_types.PairIdRefIdRef {
    const T = @TypeOf(value);
    if (T == operand_types.PairIdRefIdRef) return value;
    return .{
        .first = id(value[0]),
        .second = id(value[1]),
    };
}
