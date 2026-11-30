//! Small helpers for rebuilding container types at comptime.

const std = @import("std");

/// Rebuilds a struct or tuple type with replacement field types.
///
/// # Arguments
/// - `T`: The original struct or tuple type.
/// - `field_types`: The replacement field types, in declaration order.
///
/// # Return
/// A tuple when `T` is a tuple, otherwise an automatically laid out struct
/// with the same field names.
pub fn RebuildStruct(comptime T: type, comptime field_types: *const [@typeInfo(T).@"struct".field_types.len]type) type {
    const info = @typeInfo(T).@"struct";
    if (info.is_tuple) {
        return @Tuple(field_types);
    }

    const names = comptime blk: {
        var result: [info.field_names.len][]const u8 = undefined;
        for (info.field_names, 0..) |name, index| {
            result[index] = name;
        }
        break :blk result;
    };
    const attrs = comptime blk: {
        var result: [info.field_names.len]std.lang.Type.Struct.FieldAttributes = undefined;
        for (&result) |*attribute| {
            attribute.* = .{};
        }
        break :blk result;
    };
    return @Struct(.auto, null, &names, field_types, &attrs);
}
