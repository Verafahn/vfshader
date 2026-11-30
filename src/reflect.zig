//! Compile-time reflection over the data types shared by host and shader code.
//!
//! Types crossing the host/shader boundary may only be composed of SPIR-V
//! scalars, vectors, fixed-size arrays, and structs or tuples. External types
//! (vertex and uniform payloads) must additionally be `extern struct`s so that
//! their layout is identical on both sides.

const std = @import("std");

/// The scalar kinds accepted in shared data.
pub const ScalarKind = enum {
    f16,
    f32,
    f64,
    i8,
    i16,
    i32,
    i64,
    u8,
    u16,
    u32,
    u64,
};

/// The vertex-attribute or interface format of a leaf value.
pub const Format = struct {
    /// The scalar type.
    scalar: ScalarKind,
    /// The number of scalar components in one element.
    components: u8,
    /// The number of array elements.
    elements: u32,
};

/// A leaf of a shared data type, described for pipeline creation.
pub const Attribute = struct {
    /// The dotted field path, for example `light.color`.
    name: []const u8,
    /// The shader interface location of the first element.
    location: u32,
    /// The number of interface locations consumed by this leaf.
    location_span: u32,
    /// The byte offset inside the record. Zero for pipeline interface data.
    offset: u32,
    /// The byte size of one record leaf, including all array elements.
    size: u32,
    /// The component format.
    format: Format,
};

/// Validates a top-level external type and all of its fields.
///
/// # CompileError
/// `T` is not an `extern struct`, or a field is not representable in SPIR-V
/// storage.
pub fn validateExternal(comptime T: type) void {
    const info = @typeInfo(T);
    if (info != .@"struct") @compileError("External data type must be a struct, found '" ++ @typeName(T) ++ "'");
    if (info.@"struct".layout != .@"extern") @compileError("External data type must be an `extern struct`, found '" ++ @typeName(T) ++ "'");
    validateFields(T, true);
}

/// Validates a pipeline interface data type and all of its fields.
///
/// # CompileError
/// A field is not representable in a SPIR-V shader interface.
pub fn validateData(comptime T: type) void {
    validateFields(T, false);
}

/// Returns the number of leaf values in `T`.
pub fn leafCount(comptime T: type) usize {
    if (comptime isMatrixType(T)) return 1;
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var count: usize = 0;
            inline for (info.field_types) |field_type| {
                count += leafCount(field_type);
            }
            break :blk count;
        },
        .array, .vector, .float, .int => 1,
        else => @compileError("Invalid shared data field type '" ++ @typeName(T) ++ "'"),
    };
}

/// Returns whether `T` is a matrix type from the math module.
pub fn isMatrixType(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .@"struct" => blk: {
            if (!@hasDecl(T, "is_vfshader_matrix")) break :blk false;
            break :blk T.is_vfshader_matrix;
        },
        else => false,
    };
}

/// Returns whether `T` is a leaf value instead of a container.
pub fn isLeafType(comptime T: type) bool {
    if (comptime isMatrixType(T)) return true;
    return switch (@typeInfo(T)) {
        .array, .vector, .float, .int => true,
        else => false,
    };
}

/// Returns whether `T` contains a math matrix type.
pub fn containsMatrixType(comptime T: type) bool {
    if (comptime isMatrixType(T)) return true;
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            inline for (info.field_types) |field_type| {
                if (containsMatrixType(field_type)) break :blk true;
            }
            break :blk false;
        },
        .array => |info| containsMatrixType(info.child),
        else => false,
    };
}

/// Returns the byte size of `T` in the shared layout.
pub fn stride(comptime T: type) usize {
    return @sizeOf(T);
}

/// Returns a static description of every leaf of `T`.
///
/// # Arguments
/// - `T`: The shared data type.
/// - `with_offsets`: Whether byte offsets are computed. This requires an
///   `extern struct` type.
///
/// # Return
/// A slice referencing comptime-generated metadata.
pub fn attributes(comptime T: type, comptime with_offsets: bool) []const Attribute {
    const Holder = struct {
        const value = build: {
            var storage: [leafCount(T)]Attribute = undefined;
            var state = State{};
            fill(T, with_offsets, "", 0, &state, &storage);
            break :build storage;
        };
    };
    return &Holder.value;
}

/// Writes `value` into `destination` using the shared little-endian layout.
///
/// # Arguments
/// - `T`: The external data type.
/// - `value`: The value to serialize.
/// - `destination`: A zeroed byte buffer of at least `@sizeOf(T)` bytes.
///
/// # Note
/// Padding bytes are left untouched. Callers must zero the destination before
/// calling this function if deterministic padding is required.
pub fn writeValue(comptime T: type, value: T, destination: []u8) void {
    writeAt(T, value, destination, 0);
}

const State = struct {
    next_location: u32 = 0,
    index: usize = 0,
};

fn fill(comptime T: type, comptime with_offsets: bool, comptime path: []const u8, comptime base_offset: usize, state: *State, output: []Attribute) void {
    if (comptime isMatrixType(T)) {
        output[state.index] = .{
            .name = path,
            .location = state.next_location,
            .location_span = locationSpan(T),
            .offset = @intCast(base_offset),
            .size = @intCast(@sizeOf(T)),
            .format = formatOf(T),
        };
        state.index += 1;
        state.next_location += locationSpan(T);
        return;
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            inline for (info.field_types, info.field_names) |field_type, field_name| {
                const field_path = if (path.len == 0)
                    field_name
                else
                    std.fmt.comptimePrint("{s}.{s}", .{ path, field_name });
                const field_offset = if (with_offsets) @offsetOf(T, field_name) else 0;
                fill(field_type, with_offsets, field_path, base_offset + field_offset, state, output);
            }
        },
        .array, .vector, .float, .int => {
            output[state.index] = .{
                .name = path,
                .location = state.next_location,
                .location_span = locationSpan(T),
                .offset = @intCast(base_offset),
                .size = @intCast(@sizeOf(T)),
                .format = formatOf(T),
            };
            state.index += 1;
            state.next_location += locationSpan(T);
        },
        else => @compileError("Invalid shared data field type '" ++ @typeName(T) ++ "'"),
    }
}

fn locationSpan(comptime T: type) u32 {
    if (comptime isMatrixType(T)) return @intCast(T.columns);
    return switch (@typeInfo(T)) {
        .array => |info| blk: {
            const child_info = @typeInfo(info.child);
            if (child_info == .array) {
                const inner = child_info.array;
                if (@typeInfo(inner.child) == .float or @typeInfo(inner.child) == .int) {
                    break :blk @intCast(info.len);
                }
            }
            if ((child_info == .float or child_info == .int) and info.len >= 2 and info.len <= 4) {
                break :blk 1;
            }
            break :blk @intCast(info.len);
        },
        else => 1,
    };
}

fn formatOf(comptime T: type) Format {
    if (comptime isMatrixType(T)) return formatOf(@FieldType(T, "data"));
    return switch (@typeInfo(T)) {
        .float, .int => .{
            .scalar = scalarKind(T),
            .components = 1,
            .elements = 1,
        },
        .vector => |info| .{
            .scalar = scalarKind(info.child),
            .components = @intCast(info.len),
            .elements = 1,
        },
        .array => |info| blk: {
            const child_info = @typeInfo(info.child);
            if (child_info == .array) {
                const inner = child_info.array;
                if (@typeInfo(inner.child) == .float or @typeInfo(inner.child) == .int) {
                    break :blk .{
                        .scalar = scalarKind(inner.child),
                        .components = @intCast(inner.len),
                        .elements = @intCast(info.len),
                    };
                }
            }
            if ((child_info == .float or child_info == .int) and info.len >= 2 and info.len <= 4) {
                break :blk .{
                    .scalar = scalarKind(info.child),
                    .components = @intCast(info.len),
                    .elements = 1,
                };
            }
            var child = formatOf(info.child);
            child.elements *= @intCast(info.len);
            break :blk child;
        },
        else => @compileError("Invalid leaf type '" ++ @typeName(T) ++ "'"),
    };
}

fn scalarKind(comptime T: type) ScalarKind {
    return switch (@typeInfo(T)) {
        .float => |info| switch (info.bits) {
            16 => .f16,
            32 => .f32,
            64 => .f64,
            else => @compileError("Unsupported floating-point width in shared data"),
        },
        .int => |info| switch (info.signedness) {
            .signed => switch (info.bits) {
                8 => .i8,
                16 => .i16,
                32 => .i32,
                64 => .i64,
                else => @compileError("Unsupported integer width in shared data"),
            },
            .unsigned => switch (info.bits) {
                8 => .u8,
                16 => .u16,
                32 => .u32,
                64 => .u64,
                else => @compileError("Unsupported integer width in shared data"),
            },
        },
        else => @compileError("Invalid scalar type '" ++ @typeName(T) ++ "'"),
    };
}

fn validateFields(comptime T: type, comptime external: bool) void {
    if (comptime isMatrixType(T)) {
        validateFields(@FieldType(T, "data"), external);
        return;
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            if (external and info.layout != .@"extern") {
                @compileError("Nested external data struct '" ++ @typeName(T) ++ "' must be an `extern struct`");
            }
            if (external and info.is_tuple) {
                @compileError("Tuples cannot be used as external data structs");
            }
            inline for (info.field_types) |field_type| {
                validateFields(field_type, external);
            }
        },
        .float => |info| {
            if (info.bits != 16 and info.bits != 32 and info.bits != 64) {
                @compileError("Unsupported floating-point width in shared data");
            }
        },
        .int => |info| {
            if (info.bits != 8 and info.bits != 16 and info.bits != 32 and info.bits != 64) {
                @compileError("Unsupported integer width in shared data");
            }
        },
        .vector => |info| {
            if (info.len < 2 or info.len > 4) {
                @compileError("SPIR-V vectors must have between 2 and 4 components");
            }
            switch (@typeInfo(info.child)) {
                .float, .int => validateFields(info.child, external),
                else => @compileError("SPIR-V vectors must have a scalar component type"),
            }
        },
        .array => |info| {
            if (info.len == 0) @compileError("Empty arrays are not valid shared data");
            validateFields(info.child, external);
        },
        .@"opaque" => @compileError("Opaque shader resources cannot be embedded in shared data"),
        else => @compileError("Invalid shared data field type '" ++ @typeName(T) ++ "'"),
    }
}

fn writeAt(comptime T: type, value: T, destination: []u8, base_offset: usize) void {
    if (comptime isMatrixType(T)) {
        writeAt(@FieldType(T, "data"), value.data, destination, base_offset);
        return;
    }
    switch (@typeInfo(T)) {
        .@"struct" => |info| {
            inline for (info.field_types, info.field_names) |field_type, field_name| {
                writeAt(field_type, @field(value, field_name), destination, base_offset + @offsetOf(T, field_name));
            }
        },
        .float => |info| switch (info.bits) {
            16 => writeInteger(u16, @bitCast(@as(f16, value)), destination, base_offset),
            32 => writeInteger(u32, @bitCast(@as(f32, value)), destination, base_offset),
            64 => writeInteger(u64, @bitCast(@as(f64, value)), destination, base_offset),
            else => unreachable,
        },
        .int => |info| {
            const Unsigned = @Int(.unsigned, info.bits);
            writeInteger(Unsigned, @bitCast(value), destination, base_offset);
        },
        .vector => |info| {
            const Array = [info.len]info.child;
            const values: Array = @bitCast(value);
            inline for (values, 0..) |element, index| {
                writeAt(info.child, element, destination, base_offset + index * @sizeOf(info.child));
            }
        },
        .array => |info| {
            inline for (value, 0..) |element, index| {
                writeAt(info.child, element, destination, base_offset + index * @sizeOf(info.child));
            }
        },
        else => @compileError("Invalid shared data field type '" ++ @typeName(T) ++ "'"),
    }
}

fn writeInteger(comptime T: type, value: T, destination: []u8, offset: usize) void {
    const size = @sizeOf(T);
    std.mem.writeInt(T, destination[offset..][0..size], value, .little);
}
