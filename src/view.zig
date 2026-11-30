//! Compile-time views that wrap external data in the math types.
//!
//! Zig does not allow `@Vector` fields inside `extern struct`s, so external
//! vertex and uniform types store vectors and matrices as arrays. The
//! shader-side `load` functions return a view where:
//!
//! - `[N]T` scalars with `2 <= N <= 4` become `Vector(T, N)`.
//! - `[N][M]T` scalars become `Matrix(T, M, N)` (columns of `M` rows).
//! - `[N]@Vector(M, T)` becomes `Matrix(T, M, N)`.
//! - `@Vector(N, T)` becomes `Vector(T, N)`.
//! - Structs are viewed recursively.

const std = @import("std");
const reflect = @import("reflect.zig");
const matrix_mod = @import("math/matrix.zig");
const type_util = @import("type_util.zig");

/// Returns the shader view type for a raw external field type.
pub fn View(comptime T: type) type {
    if (comptime reflect.isMatrixType(T)) return T;
    return switch (@typeInfo(T)) {
        .vector => |info| matrix_mod.Vector(info.child, info.len),
        .array => |info| viewArray(T, info),
        .@"struct" => |info| blk: {
            var field_types: [info.field_types.len]type = undefined;
            inline for (info.field_types, 0..) |field_type, index| {
                field_types[index] = View(field_type);
            }
            break :blk type_util.RebuildStruct(T, &field_types);
        },
        .float, .int, .@"opaque" => T,
        else => @compileError("Invalid view field type '" ++ @typeName(T) ++ "'"),
    };
}

/// Constructs the shader view for a raw external value.
///
/// # Arguments
/// - `T`: The raw external type.
/// - `raw`: The value to wrap.
///
/// # Return
/// A value of type `View(T)`.
pub fn makeView(comptime T: type, raw: T) View(T) {
    if (comptime reflect.isMatrixType(T)) return raw;
    return switch (@typeInfo(T)) {
        .vector => .{ .data = raw },
        .array => |info| makeArrayView(T, info, raw),
        .@"struct" => |info| blk: {
            var result: View(T) = undefined;
            if (info.is_tuple) {
                inline for (info.field_types, 0..) |field_type, index| {
                    result[index] = makeView(field_type, raw[index]);
                }
            } else {
                inline for (info.field_types, info.field_names) |field_type, field_name| {
                    @field(result, field_name) = makeView(field_type, @field(raw, field_name));
                }
            }
            break :blk result;
        },
        .float, .int, .@"opaque" => raw,
        else => @compileError("Invalid view field type '" ++ @typeName(T) ++ "'"),
    };
}

fn viewArray(comptime T: type, comptime info: std.lang.Type.Array) type {
    const ViewType = View(info.child);
    if (comptime isColumnMatrix(T)) {
        const column = @typeInfo(info.child).vector;
        return matrix_mod.Matrix(column.child, column.len, info.len);
    }
    if (comptime isNestedColumnMatrix(T)) {
        const inner = @typeInfo(info.child).array;
        const scalar = inner.child;
        return matrix_mod.Matrix(scalar, inner.len, info.len);
    }
    if (comptime isScalarArray(T) and info.len >= 2 and info.len <= 4) {
        return matrix_mod.Vector(info.child, info.len);
    }
    return [info.len]ViewType;
}

fn makeArrayView(comptime T: type, comptime info: std.lang.Type.Array, raw: T) View(T) {
    if (comptime isColumnMatrix(T)) {
        return .{ .data = @bitCast(raw) };
    }
    if (comptime isNestedColumnMatrix(T)) {
        return .{ .data = @bitCast(raw) };
    }
    if (comptime isScalarArray(T) and info.len >= 2 and info.len <= 4) {
        return .{ .data = @bitCast(raw) };
    }
    var result: [info.len]View(info.child) = undefined;
    inline for (raw, 0..) |element, index| {
        result[index] = makeView(info.child, element);
    }
    return result;
}

/// Returns whether `T` is an array of vectors.
pub fn isColumnMatrix(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .array => |info| switch (@typeInfo(info.child)) {
            .vector => true,
            else => false,
        },
        else => false,
    };
}

/// Returns whether `T` is an array of arrays of scalars.
pub fn isNestedColumnMatrix(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .array => |info| switch (@typeInfo(info.child)) {
            .array => |inner| switch (@typeInfo(inner.child)) {
                .float, .int => true,
                else => false,
            },
            else => false,
        },
        else => false,
    };
}

fn isScalarArray(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .array => |info| switch (@typeInfo(info.child)) {
            .float, .int => true,
            else => false,
        },
        else => false,
    };
}
