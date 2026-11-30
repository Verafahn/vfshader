//! Encodes the symbolic SPIR-V representation into a SPIR-V binary module.

const std = @import("std");
const Allocator = std.mem.Allocator;

const instruction_mod = @import("generated/instruction.zig");
const opcodes = @import("generated/opcodes.zig");
const enums = @import("generated/operand_kinds.zig");
const id_mod = @import("id.zig");
const operand_types = @import("operand_types.zig");
const number_mod = @import("number.zig");
const binary = @import("binary.zig");

/// A symbolic SPIR-V instruction.
pub const Instruction = instruction_mod.Instruction;

/// A SPIR-V identifier.
pub const Id = id_mod.Id;

/// Errors reported while encoding a module.
pub const Error = error{
    /// Two instructions define the same result identifier.
    DuplicateResultId,
    /// An identifier has no definition.
    UndefinedId,
    /// An identifier is zero or otherwise invalid.
    InvalidId,
    /// A parameterized operand has an inconsistent parameter count.
    InvalidParameterCount,
    /// A bit-enum value contains an unknown bit.
    InvalidBitEnum,
    /// A value-enum value is not defined by the specification.
    InvalidValueEnum,
    /// A literal width is not supported by the encoder.
    UnsupportedLiteralWidth,
    /// A string literal contains a NUL byte.
    InvalidString,
};

/// Options controlling module encoding.
pub const Options = struct {
    /// The SPIR-V version written to the header.
    version: binary.Version = .{},
    /// The generator magic number written to the header.
    generator: u32 = 0,
    /// The schema word written to the header.
    schema: u32 = 0,
};

const TypeInfo = struct {
    width: u16,
    signedness: std.lang.Signedness,
};

const Context = struct {
    gpa: Allocator,
    name_ids: std.StringHashMap(u32),
    numeric_ids: std.AutoHashMap(u32, void),
    used_ids: std.AutoHashMap(u32, void),
    type_info: std.AutoHashMap(u32, TypeInfo),
    next_id: u32 = 1,
    max_id: u32 = 0,

    fn init(gpa: Allocator) Context {
        return .{
            .gpa = gpa,
            .name_ids = std.StringHashMap(u32).init(gpa),
            .numeric_ids = std.AutoHashMap(u32, void).init(gpa),
            .used_ids = std.AutoHashMap(u32, void).init(gpa),
            .type_info = std.AutoHashMap(u32, TypeInfo).init(gpa),
        };
    }

    fn deinit(self: *Context) void {
        self.name_ids.deinit();
        self.numeric_ids.deinit();
        self.used_ids.deinit();
        self.type_info.deinit();
    }

    fn resolve(self: *Context, id: Id) Error!u32 {
        return switch (id) {
            .num => |value| blk: {
                if (value == 0) return error.InvalidId;
                break :blk value;
            },
            .name => |name| self.name_ids.get(name) orelse error.UndefinedId,
        };
    }

    fn assign(self: *Context, id: Id) (Error || Allocator.Error)!u32 {
        switch (id) {
            .num => |value| {
                if (value == 0) return error.InvalidId;
                if (self.numeric_ids.contains(value)) return error.DuplicateResultId;
                try self.numeric_ids.put(value, {});
                self.max_id = @max(self.max_id, value);
                return value;
            },
            .name => |name| {
                if (name.len == 0) return error.InvalidId;
                if (self.name_ids.contains(name)) return error.DuplicateResultId;
                while (self.used_ids.contains(self.next_id)) {
                    self.next_id += 1;
                }
                const value = self.next_id;
                self.next_id += 1;
                try self.name_ids.put(name, value);
                try self.used_ids.put(value, {});
                self.max_id = @max(self.max_id, value);
                return value;
            },
        }
    }
};

/// Encodes `instructions` into a SPIR-V word stream.
pub fn assemble(allocator: Allocator, instructions: []const Instruction, options: Options) (Error || Allocator.Error)![]u32 {
    var context = Context.init(allocator);
    defer context.deinit();

    try bindResultIds(&context, instructions);
    try scanTypes(&context, instructions);

    var output: std.ArrayList(u32) = .empty;
    errdefer output.deinit(allocator);

    try output.appendSlice(allocator, &.{
        binary.magic,
        options.version.toWord(),
        options.generator,
        0,
        options.schema,
    });

    for (instructions) |instruction| {
        try encodeInstruction(&context, allocator, &output, instruction);
    }

    output.items[3] = context.max_id + 1;
    return output.toOwnedSlice(allocator);
}

/// Encodes `instructions` into a little-endian SPIR-V binary.
pub fn assembleBytes(allocator: Allocator, instructions: []const Instruction, options: Options) (Error || binary.Error || Allocator.Error)![]u8 {
    const words = try assemble(allocator, instructions, options);
    defer allocator.free(words);
    return binary.bytesFromWords(allocator, words);
}

fn bindResultIds(context: *Context, instructions: []const Instruction) (Error || Allocator.Error)!void {
    // Reserve explicit numeric identifiers first so that symbolic identifiers
    // cannot collide with them.
    for (instructions) |instruction| {
        const result = resultIdOf(instruction) orelse continue;
        switch (result) {
            .num => |value| {
                if (value == 0) return error.InvalidId;
                if (context.used_ids.contains(value)) return error.DuplicateResultId;
                try context.used_ids.put(value, {});
                try context.numeric_ids.put(value, {});
                context.max_id = @max(context.max_id, value);
            },
            .name => {},
        }
    }

    // Assign identifiers to every symbolic result in definition order.
    for (instructions) |instruction| {
        const result = resultIdOf(instruction) orelse continue;
        switch (result) {
            .num => {},
            .name => {
                _ = try context.assign(result);
            },
        }
    }
}

fn scanTypes(context: *Context, instructions: []const Instruction) (Error || Allocator.Error)!void {
    for (instructions) |instruction| {
        switch (instruction) {
            .type_int => |payload| {
                const id = try context.resolve(payload.id_result);
                const width = std.math.cast(u16, payload.width) orelse return error.UnsupportedLiteralWidth;
                if (width == 0) return error.UnsupportedLiteralWidth;
                try context.type_info.put(id, .{
                    .width = width,
                    .signedness = if (payload.signedness == 0) .unsigned else .signed,
                });
            },
            .type_float => |payload| {
                const id = try context.resolve(payload.id_result);
                const width = std.math.cast(u16, payload.width) orelse return error.UnsupportedLiteralWidth;
                if (width == 0) return error.UnsupportedLiteralWidth;
                try context.type_info.put(id, .{
                    .width = width,
                    .signedness = .unsigned,
                });
            },
            else => {},
        }
    }
}

noinline fn resultIdOf(instruction: Instruction) ?Id {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |payload, tag| {
            const Payload = @TypeOf(payload);
            if (Payload == void) return null;
            const info = &opcodes.infos[@backingInt(tag)];
            const fields = @typeInfo(Payload).@"struct";
            inline for (info.operands, 0..) |operand, index| {
                if (operand.kind == .id_result) {
                    if (index >= fields.field_types.len) return null;
                    return @field(payload, fields.field_names[index]);
                }
            }
            return null;
        },
    }
}

noinline fn encodeInstruction(context: *Context, allocator: Allocator, output: *std.ArrayList(u32), instruction: Instruction) (Error || Allocator.Error)!void {
    @setEvalBranchQuota(1_000_000);
    var operands: std.ArrayList(u32) = .empty;
    defer operands.deinit(allocator);

    switch (instruction) {
        inline else => |payload, tag| {
            const info = &opcodes.infos[@backingInt(tag)];
            const Payload = @TypeOf(payload);
            var number_width: u16 = 32;
            if (Payload != void) {
                const fields = @typeInfo(Payload).@"struct";
                if (comptime isConstantInstruction(info.opcode)) {
                    const type_id: Id = payload.id_result_type;
                    const type_number = try context.resolve(type_id);
                    if (context.type_info.get(type_number)) |type_info| {
                        number_width = type_info.width;
                    }
                }
                inline for (info.operands, 0..) |operand, index| {
                    if (index >= fields.field_types.len) return error.InvalidParameterCount;
                    try encodeField(context, allocator, &operands, operand.kind, @field(payload, fields.field_names[index]), number_width);
                }
            }
            const word_count: u32 = @intCast(operands.items.len + 1);
            if (word_count > std.math.maxInt(u16)) return error.InvalidParameterCount;
            try output.append(allocator, (word_count << 16) | @backingInt(info.opcode));
            try output.appendSlice(allocator, operands.items);
        },
    }
}

fn isConstantInstruction(comptime opcode: opcodes.Opcode) bool {
    return opcode == .OpConstant or opcode == .OpSpecConstant;
}

noinline fn encodeField(context: *Context, allocator: Allocator, output: *std.ArrayList(u32), comptime kind: enums.Kind, value: anytype, number_width: u16) (Error || Allocator.Error)!void {
    if (kind == .literal_string) {
        switch (@typeInfo(@TypeOf(value))) {
            .optional => if (value) |inner| try encodeString(allocator, output, inner),
            else => try encodeString(allocator, output, value),
        }
        return;
    }
    switch (@typeInfo(@TypeOf(value))) {
        .optional => {
            if (value) |inner| {
                try encodeValue(context, allocator, output, kind, inner, number_width);
            }
        },
        .pointer => |pointer| {
            if (pointer.size == .slice) {
                for (value) |item| {
                    try encodeValue(context, allocator, output, kind, item, number_width);
                }
            } else {
                try encodeValue(context, allocator, output, kind, value, number_width);
            }
        },
        else => try encodeValue(context, allocator, output, kind, value, number_width),
    }
}

noinline fn encodeValue(context: *Context, allocator: Allocator, output: *std.ArrayList(u32), comptime kind: enums.Kind, value: anytype, number_width: u16) (Error || Allocator.Error)!void {
    switch (kind) {
        .id_result, .id_result_type, .id_ref, .id_scope, .id_memory_semantics => {
            try output.append(allocator, try context.resolve(value));
            return;
        },
        .literal_integer, .literal_ext_inst_integer => {
            try output.append(allocator, @intCast(value));
            return;
        },
        .literal_float => {
            try output.append(allocator, @bitCast(@as(f32, @floatCast(value))));
            return;
        },
        .literal_context_dependent_number => {
            const number: number_mod.Number = value;
            try number.encode(number_width, output, allocator);
            return;
        },
        .literal_spec_constant_op_integer => {
            try output.append(allocator, @backingInt(value));
            return;
        },
        else => {},
    }

    const T = @TypeOf(value);

    if (comptime isValueEnumWrapper(T)) {
        try output.append(allocator, @backingInt(value.value));
        const params = value.parameterSlice();
        if (params.len != @as(usize, value.param_count)) return error.InvalidParameterCount;
        for (params) |parameter| {
            try encodeParameter(context, allocator, output, parameter);
        }
        return;
    }

    if (comptime isBitEnumWrapper(T)) {
        try output.append(allocator, value.mask);
        const params = value.parameterSlice();
        if (params.len != @as(usize, value.param_count)) return error.InvalidParameterCount;
        for (params) |parameter| {
            try encodeParameter(context, allocator, output, parameter);
        }
        return;
    }

    switch (@typeInfo(T)) {
        .@"enum" => {
            try output.append(allocator, @backingInt(value));
            return;
        },
        .@"struct" => {
            return encodeComposite(context, allocator, output, kind, value);
        },
        .int, .comptime_int => {
            try output.append(allocator, @intCast(value));
            return;
        },
        else => @compileError("Unsupported SPIR-V operand value type '" ++ @typeName(T) ++ "'"),
    }
}

noinline fn encodeComposite(context: *Context, allocator: Allocator, output: *std.ArrayList(u32), comptime kind: enums.Kind, value: anytype) (Error || Allocator.Error)!void {
    switch (kind) {
        .pair_literal_integer_id_ref => {
            try output.append(allocator, value.literal);
            try output.append(allocator, try context.resolve(value.id));
        },
        .pair_id_ref_literal_integer => {
            try output.append(allocator, try context.resolve(value.id));
            try output.append(allocator, value.literal);
        },
        .pair_id_ref_id_ref => {
            try output.append(allocator, try context.resolve(value.first));
            try output.append(allocator, try context.resolve(value.second));
        },
        else => @compileError("Unsupported composite operand kind"),
    }
}

fn encodeParameter(context: *Context, allocator: Allocator, output: *std.ArrayList(u32), parameter: operand_types.BitParam) (Error || Allocator.Error)!void {
    switch (parameter) {
        .id => |id| try output.append(allocator, try context.resolve(id)),
        .literal => |literal| try output.append(allocator, literal),
        .float => |float| try output.append(allocator, @bitCast(float)),
        .string => |string| try encodeString(allocator, output, string),
    }
}

fn encodeString(allocator: Allocator, output: *std.ArrayList(u32), string: []const u8) (Error || Allocator.Error)!void {
    if (std.mem.indexOfScalar(u8, string, 0) != null) return error.InvalidString;
    const byte_count = string.len + 1;
    const word_count = (byte_count + 3) / 4;
    var word_index: usize = 0;
    while (word_index < word_count) : (word_index += 1) {
        var word: u32 = 0;
        var byte_index: usize = 0;
        while (byte_index < 4) : (byte_index += 1) {
            const index = word_index * 4 + byte_index;
            const byte: u8 = if (index < string.len) string[index] else 0;
            word |= @as(u32, byte) << @intCast(byte_index * 8);
        }
        try output.append(allocator, word);
    }
}

fn isValueEnumWrapper(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var has_value = false;
            var has_params = false;
            for (info.field_names) |field_name| {
                if (std.mem.eql(u8, field_name, "value")) has_value = true;
                if (std.mem.eql(u8, field_name, "params")) has_params = true;
            }
            break :blk has_value and has_params;
        },
        else => false,
    };
}

fn isBitEnumWrapper(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .@"struct" => |info| blk: {
            var has_mask = false;
            var has_params = false;
            for (info.field_names) |field_name| {
                if (std.mem.eql(u8, field_name, "mask")) has_mask = true;
                if (std.mem.eql(u8, field_name, "params")) has_params = true;
            }
            break :blk has_mask and has_params;
        },
        else => false,
    };
}
