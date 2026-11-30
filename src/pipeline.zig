//! Inter-stage shader data shared between pipeline stages.

const std = @import("std");
const reflect = @import("reflect.zig");
const spirv_target = @import("spirv/target.zig");
const type_util = @import("type_util.zig");
const interface_names = @import("interface_names.zig");

/// The direction of a pipeline interface.
pub const Direction = enum {
    /// Data received from the previous stage.
    in,
    /// Data sent to the next stage.
    out,
};

/// Returns the pipeline interface helpers for `Data`.
///
/// # Arguments
/// - `Data`: A struct, tuple, array, vector, or scalar describing the
///   interface.
/// - `direction`: Whether the data is read from the previous stage or written
///   for the next stage.
///
/// # Return
/// A namespace with a shader-side `load` function and host-side layout
/// metadata.
///
/// # Note
/// The same `Data` type can be used for both directions, which allows one
/// source file to be compiled into multiple stages. A module may use at most
/// one pipeline interface per direction and at most
/// [`max_pipeline_leaves`](interface_names.max_pipeline_leaves) leaves.
pub fn Pipeline(comptime Data: type, comptime direction: Direction) type {
    if (comptime reflect.containsMatrixType(Data)) {
        @compileError("Pipeline data must use raw @Vector or array types, not math matrix wrappers");
    }
    reflect.validateData(Data);
    const address_space: std.lang.AddressSpace = switch (direction) {
        .in => .input,
        .out => .output,
    };
    const is_input = direction == .in;
    if (reflect.leafCount(Data) > interface_names.max_pipeline_leaves) {
        @compileError("Pipeline interface exceeds max_pipeline_leaves");
    }

    return struct {
        /// The interface data type.
        pub const data_type = Data;
        /// The interface direction.
        pub const direction_value = direction;

        /// Returns the type returned by [`load`].
        pub fn LoadType() type {
            return switch (direction) {
                .in => Data,
                .out => PointerTree(Data, address_space, is_input),
            };
        }

        /// Loads the interface for the current invocation.
        ///
        /// # Return
        /// The incoming values for `.in`, or a struct of pointers to output
        /// variables for `.out`.
        ///
        /// # Note
        /// This function is only available in SPIR-V shaders.
        pub fn load() LoadType() {
            if (comptime !spirv_target.isSpirv()) @compileError("Pipeline.load is only available in SPIR-V shaders");
            if (comptime direction == .in) {
                return loadValues(Data, address_space, is_input, 0);
            } else {
                return loadPointers(Data, address_space, is_input, 0);
            }
        }

        /// Returns the interface location descriptions.
        pub inline fn attributes() []const reflect.Attribute {
            return reflect.attributes(Data, false);
        }

        /// Returns the number of interface locations consumed by `Data`.
        pub fn locationCount() u32 {
            const all = attributes();
            if (all.len == 0) return 0;
            const last = all[all.len - 1];
            return last.location + last.location_span;
        }
    };
}

fn PointerTree(comptime T: type, comptime address_space: std.lang.AddressSpace, comptime is_input: bool) type {
    if (comptime reflect.isLeafType(T)) return interfacePointer(T, address_space);
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var field_types: [info.field_types.len]type = undefined;
            inline for (info.field_types, 0..) |field_type, index| {
                field_types[index] = PointerTree(field_type, address_space, is_input);
            }
            break :blk type_util.RebuildStruct(T, &field_types);
        },
        else => interfacePointer(T, address_space),
    };
}

fn interfacePointer(comptime T: type, comptime address_space: std.lang.AddressSpace) type {
    if (comptime spirv_target.isSpirv()) return *addrspace(address_space) T;
    return *T;
}

fn loadValues(comptime T: type, comptime address_space: std.lang.AddressSpace, comptime is_input: bool, comptime leaf_index: usize) T {
    if (comptime reflect.isLeafType(T)) {
        const pointer = @extern(*addrspace(address_space) T, .{ .name = interfaceName(is_input, leaf_index) });
        return pointer.*;
    }
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var result: T = undefined;
            comptime var next_index = leaf_index;
            if (info.is_tuple) {
                inline for (info.field_types, 0..) |field_type, index| {
                    result[index] = loadValues(field_type, address_space, is_input, next_index);
                    next_index += comptime reflect.leafCount(field_type);
                }
            } else {
                inline for (info.field_types, info.field_names) |field_type, field_name| {
                    @field(result, field_name) = loadValues(field_type, address_space, is_input, next_index);
                    next_index += comptime reflect.leafCount(field_type);
                }
            }
            break :blk result;
        },
        else => @compileError("Invalid pipeline data field type '" ++ @typeName(T) ++ "'"),
    };
}

fn loadPointers(comptime T: type, comptime address_space: std.lang.AddressSpace, comptime is_input: bool, comptime leaf_index: usize) PointerTree(T, address_space, is_input) {
    if (comptime reflect.isLeafType(T)) {
        return @extern(*addrspace(address_space) T, .{ .name = interfaceName(is_input, leaf_index) });
    }
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var result: PointerTree(T, address_space, is_input) = undefined;
            comptime var next_index = leaf_index;
            if (info.is_tuple) {
                inline for (info.field_types, 0..) |field_type, index| {
                    result[index] = loadPointers(field_type, address_space, is_input, next_index);
                    next_index += comptime reflect.leafCount(field_type);
                }
            } else {
                inline for (info.field_types, info.field_names) |field_type, field_name| {
                    @field(result, field_name) = loadPointers(field_type, address_space, is_input, next_index);
                    next_index += comptime reflect.leafCount(field_type);
                }
            }
            break :blk result;
        },
        else => @compileError("Invalid pipeline data field type '" ++ @typeName(T) ++ "'"),
    };
}

fn interfaceName(comptime is_input: bool, comptime index: usize) [:0]const u8 {
    // return if (is_input)
    //     interface_names.pipeline_input_names[index]
    // else
    //     interface_names.pipeline_output_names[index];

    // The name is not important.
    _ = is_input;
    _ = index;
    return "_";
}
