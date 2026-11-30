//! Decodes a SPIR-V binary module into the symbolic instruction representation.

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

/// A decoded SPIR-V module.
///
/// All instruction payloads reference memory owned by `arena`; call
/// [`Module.deinit`] when the module is no longer needed.
pub const Module = struct {
    /// The top-level allocator used by the module.
    arena: std.heap.ArenaAllocator,
    /// The decoded instructions.
    instructions: []Instruction,
    /// The module version.
    version: binary.Version,
    /// The generator magic number.
    generator: u32,
    /// The schema word.
    schema: u32,

    /// Releases all memory owned by the module.
    pub fn deinit(self: *Module) void {
        self.arena.deinit();
    }
};

/// Errors reported while decoding a module.
pub const Error = error{
    /// The module header is invalid.
    InvalidHeader,
    /// An instruction uses an unknown opcode.
    UnknownOpcode,
    /// An instruction word count is zero or exceeds the input.
    InvalidInstructionLength,
    /// The instruction stream ends in the middle of an operand.
    UnexpectedEndOfStream,
    /// A value-enum operand has an unknown value.
    InvalidValueEnum,
    /// A bit-enum operand has an unknown bit.
    InvalidBitEnum,
    /// A literal operand is malformed.
    InvalidLiteral,
    /// An instruction has more operand words than its metadata describes.
    TrailingOperands,
    /// A string literal is not terminated.
    UnterminatedString,
};

/// Options controlling module decoding.
pub const Options = struct {
    /// Whether identifiers are decoded as symbolic names or numeric values.
    id_mode: operand_types.IdMode = .symbolic,
};

const TypeInfo = struct {
    width: u16,
    signedness: std.lang.Signedness,
    is_float: bool,
};

const Context = struct {
    allocator: Allocator,
    names: std.AutoHashMap(u32, []const u8),
    used_names: std.StringHashMap(void),
    type_info: std.AutoHashMap(u32, TypeInfo),
    id_mode: operand_types.IdMode,
    number_width: u16 = 32,
    number_signedness: std.lang.Signedness = .unsigned,
    number_is_float: bool = false,

    fn init(allocator: Allocator, options: Options) Context {
        return .{
            .allocator = allocator,
            .names = std.AutoHashMap(u32, []const u8).init(allocator),
            .used_names = std.StringHashMap(void).init(allocator),
            .type_info = std.AutoHashMap(u32, TypeInfo).init(allocator),
            .id_mode = options.id_mode,
        };
    }

    noinline fn idFromNumber(self: *Context, number: u32) (Error || Allocator.Error)!Id {
        if (self.id_mode == .numeric) return .{ .num = number };
        if (number == 0) return error.InvalidLiteral;
        if (self.names.get(number)) |name| return .{ .name = name };
        const name = try std.fmt.allocPrint(self.allocator, "id{d}", .{number});
        const interned = try self.uniqueName(name);
        try self.names.put(number, interned);
        return .{ .name = interned };
    }

    fn uniqueName(self: *Context, candidate: []const u8) Allocator.Error![]const u8 {
        var name = candidate;
        var suffix: usize = 2;
        while (self.used_names.contains(name)) : (suffix += 1) {
            name = try std.fmt.allocPrint(self.allocator, "{s}_{d}", .{ candidate, suffix });
        }
        try self.used_names.put(name, {});
        return name;
    }
};

const Reader = struct {
    words: []const u32,
    pos: usize = 0,

    fn readWord(self: *Reader) Error!u32 {
        if (self.pos >= self.words.len) return error.UnexpectedEndOfStream;
        const word = self.words[self.pos];
        self.pos += 1;
        return word;
    }

    fn atEnd(self: *Reader) bool {
        return self.pos >= self.words.len;
    }
};

/// Decodes a SPIR-V word stream into a symbolic module.
pub fn decode(allocator: Allocator, words: []const u32, options: Options) (Error || Allocator.Error)!Module {
    var arena = std.heap.ArenaAllocator.init(allocator);
    errdefer arena.deinit();
    const arena_allocator = arena.allocator();

    const header = binary.readHeader(words) catch return error.InvalidHeader;
    var context = Context.init(arena_allocator, options);

    var instruction_count: usize = 0;
    var cursor: usize = 5;
    while (cursor < words.len) {
        const word = words[cursor];
        const word_count: usize = word >> 16;
        if (word_count == 0 or cursor + word_count > words.len) return error.InvalidInstructionLength;
        instruction_count += 1;
        cursor += word_count;
    }

    const instructions = try arena_allocator.alloc(Instruction, instruction_count);

    if (options.id_mode == .symbolic) {
        try assignNames(&context, words);
    }
    try scanTypes(&context, words);

    var index: usize = 0;
    cursor = 5;
    while (cursor < words.len) {
        const word = words[cursor];
        const word_count: usize = word >> 16;
        const raw_opcode: u16 = @truncate(word);
        var reader: Reader = .{
            .words = words[cursor + 1 .. cursor + word_count],
        };
        instructions[index] = try decodeInstruction(&context, &reader, raw_opcode);
        if (!reader.atEnd()) return error.TrailingOperands;
        index += 1;
        cursor += word_count;
    }

    return .{
        .arena = arena,
        .instructions = instructions,
        .version = header.version,
        .generator = header.generator,
        .schema = header.schema,
    };
}

/// Decodes a little-endian SPIR-V binary into a symbolic module.
pub fn decodeBytes(allocator: Allocator, bytes: []const u8, options: Options) (Error || binary.Error || Allocator.Error)!Module {
    const words = try binary.wordsFromBytes(allocator, bytes);
    defer allocator.free(words);
    return decode(allocator, words, options);
}

fn assignNames(context: *Context, words: []const u32) Allocator.Error!void {
    @setEvalBranchQuota(1_000_000);
    var entry_names = std.AutoHashMap(u32, []const u8).init(context.allocator);
    defer entry_names.deinit();

    var cursor: usize = 5;
    while (cursor < words.len) {
        const word_count: usize = words[cursor] >> 16;
        const raw_opcode: u16 = @truncate(words[cursor]);
        if (opcodes.opcodeFromInt(raw_opcode)) |opcode| {
            if (opcode == .OpEntryPoint) {
                if (word_count >= 3) {
                    const function_id = words[cursor + 2];
                    const raw_name = readStringAt(words, cursor + 3, cursor + word_count) orelse "";
                    const name = try context.uniqueName(try sanitizeName(context.allocator, raw_name));
                    try entry_names.put(function_id, name);
                }
            }
        }
        cursor += word_count;
    }

    cursor = 5;
    while (cursor < words.len) {
        const word_count: usize = words[cursor] >> 16;
        const raw_opcode: u16 = @truncate(words[cursor]);
        if (word_count >= 2) {
            const opcode = opcodes.opcodeFromInt(raw_opcode) orelse {
                cursor += word_count;
                continue;
            };
            const info = opcodes.infoForOpcode(opcode);
            var result_index: ?usize = null;
            for (info.operands, 0..) |operand, operand_index| {
                if (operand.kind == .id_result) {
                    result_index = operand_index;
                    break;
                }
            }
            if (result_index) |operand_index| {
                const result_id = words[cursor + 1 + operand_index];
                if (entry_names.get(result_id)) |entry_name| {
                    try context.names.put(result_id, entry_name);
                } else {
                    const suggestion = try suggestName(context.allocator, words, cursor, word_count, opcode);
                    try context.names.put(result_id, try context.uniqueName(suggestion));
                }
            }
        }
        cursor += word_count;
    }
}

fn scanTypes(context: *Context, words: []const u32) Allocator.Error!void {
    var cursor: usize = 5;
    while (cursor < words.len) {
        const word_count: usize = words[cursor] >> 16;
        const raw_opcode: u16 = @truncate(words[cursor]);
        if (opcodes.opcodeFromInt(raw_opcode)) |opcode| {
            if (opcode == .OpTypeInt and word_count >= 4) {
                const result_id = words[cursor + 1];
                const width = std.math.cast(u16, words[cursor + 2]) orelse 32;
                const signedness: std.lang.Signedness = if (words[cursor + 3] == 0) .unsigned else .signed;
                try context.type_info.put(result_id, .{ .width = width, .signedness = signedness, .is_float = false });
            } else if (opcode == .OpTypeFloat and word_count >= 3) {
                const result_id = words[cursor + 1];
                const width = std.math.cast(u16, words[cursor + 2]) orelse 32;
                try context.type_info.put(result_id, .{ .width = width, .signedness = .unsigned, .is_float = true });
            }
        }
        cursor += word_count;
    }
}

fn suggestName(allocator: Allocator, words: []const u32, cursor: usize, word_count: usize, opcode: opcodes.Opcode) Allocator.Error![]const u8 {
    const name = switch (opcode) {
        .OpTypeVoid => "void",
        .OpTypeBool => "bool",
        .OpTypeInt => blk: {
            if (word_count >= 4) {
                const width = words[cursor + 2];
                const signedness = words[cursor + 3];
                const prefix = if (signedness == 0) "u" else "i";
                break :blk try std.fmt.allocPrint(allocator, "{s}{d}", .{ prefix, width });
            }
            break :blk "int";
        },
        .OpTypeFloat => blk: {
            if (word_count >= 3) {
                break :blk try std.fmt.allocPrint(allocator, "f{d}", .{words[cursor + 2]});
            }
            break :blk "float";
        },
        .OpTypeVector => blk: {
            if (word_count >= 4) {
                break :blk try std.fmt.allocPrint(allocator, "v{d}", .{words[cursor + 3]});
            }
            break :blk "vector";
        },
        .OpTypeMatrix => "matrix",
        .OpTypePointer => "ptr",
        .OpTypeFunction => "fn",
        .OpTypeArray => "array",
        .OpTypeRuntimeArray => "runtime_array",
        .OpTypeStruct => "struct",
        .OpTypeImage => "image",
        .OpTypeSampler => "sampler",
        .OpTypeSampledImage => "sampled_image",
        .OpConstant, .OpSpecConstant => "constant",
        .OpConstantComposite, .OpSpecConstantComposite => "constants",
        .OpVariable => "var",
        .OpFunction => "function",
        .OpLabel => "label",
        .OpString => "string",
        .OpExtInstImport => "ext_inst",
        else => "id",
    };
    return name;
}

fn readStringAt(words: []const u32, start: usize, end: usize) ?[]const u8 {
    const bytes = std.mem.sliceAsBytes(words[start..end]);
    const nul = std.mem.indexOfScalar(u8, bytes, 0) orelse return null;
    return bytes[0..nul];
}

fn sanitizeName(allocator: Allocator, name: []const u8) Allocator.Error![]const u8 {
    var result: std.ArrayList(u8) = .empty;
    defer result.deinit(allocator);
    for (name) |character| {
        if (std.ascii.isAlphanumeric(character) or character == '_') {
            try result.append(allocator, character);
        } else {
            try result.append(allocator, '_');
        }
    }
    if (result.items.len == 0) return "entry";
    if (std.ascii.isDigit(result.items[0])) {
        try result.insert(allocator, 0, '_');
    }
    return result.toOwnedSlice(allocator);
}

noinline fn decodeInstruction(context: *Context, reader: *Reader, raw_opcode: u16) (Error || Allocator.Error)!Instruction {
    @setEvalBranchQuota(4_000_000);
    inline for (opcodes.infos, 0..) |info, index| {
        if (@backingInt(info.opcode) == raw_opcode) {
            return decodeKnown(context, reader, index);
        }
    }
    return error.UnknownOpcode;
}

noinline fn decodeKnown(context: *Context, reader: *Reader, comptime index: u16) (Error || Allocator.Error)!Instruction {
    const info = &opcodes.infos[index];
    const Tag = std.meta.Tag(Instruction);
    const tag: Tag = @fromBackingInt(@intCast(index));
    const tag_name = @tagName(tag);
    const Payload = @FieldType(Instruction, tag_name);

    if (Payload == void) {
        return @unionInit(Instruction, tag_name, {});
    }

    if (comptime info.opcode == .OpConstant or info.opcode == .OpSpecConstant) {
        if (reader.words.len > 0) {
            const type_id = reader.words[0];
            if (context.type_info.get(type_id)) |type_info| {
                context.number_width = type_info.width;
                context.number_signedness = type_info.signedness;
                context.number_is_float = type_info.is_float;
            } else {
                context.number_width = 32;
                context.number_signedness = .unsigned;
                context.number_is_float = false;
            }
        }
    }

    var payload: Payload = undefined;
    const fields = @typeInfo(Payload).@"struct";
    inline for (info.operands, 0..) |operand, operand_index| {
        if (operand_index >= fields.field_types.len) return error.InvalidInstructionLength;
        @field(payload, fields.field_names[operand_index]) = try decodeField(
            context,
            reader,
            fields.field_types[operand_index],
            operand.kind,
            operand.quantifier,
        );
    }
    return @unionInit(Instruction, tag_name, payload);
}

noinline fn decodeField(context: *Context, reader: *Reader, comptime FT: type, comptime kind: enums.Kind, comptime quantifier: opcodes.Quantifier) (Error || Allocator.Error)!FT {
    switch (quantifier) {
        .optional => {
            if (reader.atEnd()) return null;
            const Child = @typeInfo(FT).optional.child;
            return try decodeSingle(context, reader, Child, kind);
        },
        .variadic => {
            const Child = @typeInfo(FT).pointer.child;
            var items: std.ArrayList(Child) = .empty;
            defer items.deinit(context.allocator);
            while (!reader.atEnd()) {
                try items.append(context.allocator, try decodeSingle(context, reader, Child, kind));
            }
            return try items.toOwnedSlice(context.allocator);
        },
        .one => return try decodeSingle(context, reader, FT, kind),
    }
}

noinline fn decodeSingle(context: *Context, reader: *Reader, comptime T: type, comptime kind: enums.Kind) (Error || Allocator.Error)!T {
    if (comptime isValueEnumWrapper(T)) {
        const raw = try reader.readWord();
        const flags = comptime enums.valueEnumFlagsOf(kind);
        const flag = findValueEnumFlag(flags, raw) orelse return error.InvalidValueEnum;
        const params = try decodeParameters(context, reader, flag.parameters);
        return T.fromRaw(@fromBackingInt(@intCast(raw)), params);
    }

    if (comptime isBitEnumWrapper(T)) {
        const mask = try reader.readWord();
        const flags = comptime enums.flagsOf(kind);
        var param_list: std.ArrayList(operand_types.BitParam) = .empty;
        defer param_list.deinit(context.allocator);
        var bit: u5 = 0;
        while (true) : (bit += 1) {
            const bit_mask: u32 = @as(u32, 1) << bit;
            if (bit_mask > mask) break;
            if (mask & bit_mask == 0) continue;
            const flag = findBitFlag(flags, bit_mask) orelse return error.InvalidBitEnum;
            const params = try decodeParameters(context, reader, flag.parameters);
            defer context.allocator.free(params);
            try param_list.appendSlice(context.allocator, params);
            if (bit == 31) break;
        }
        return T.fromRaw(mask, param_list.items);
    }

    switch (@typeInfo(T)) {
        .@"enum" => {
            if (comptime kind == .literal_spec_constant_op_integer) {
                const raw = try reader.readWord();
                const opcode = opcodes.opcodeFromInt(@intCast(raw)) orelse return error.InvalidLiteral;
                return opcode;
            }
            const raw = try reader.readWord();
            return T.fromInt(raw) orelse error.InvalidValueEnum;
        },
        .pointer => {
            return try readString(context, reader);
        },
        .float => {
            const raw = try reader.readWord();
            return @bitCast(raw);
        },
        .int => {
            return try reader.readWord();
        },
        .@"union" => {
            if (comptime T == operand_types.Number) {
                const word_count: usize = if (context.number_width > 32) 2 else 1;
                var words = [_]u32{ 0, 0 };
                for (words[0..word_count]) |*word| word.* = try reader.readWord();
                if (context.number_is_float) {
                    return switch (context.number_width) {
                        16 => .{ .float = @floatCast(@as(f16, @bitCast(@as(u16, @truncate(words[0]))))) },
                        32 => .{ .float = @as(f32, @bitCast(words[0])) },
                        64 => .{ .float = @as(f64, @bitCast(@as(u64, words[0]) | (@as(u64, words[1]) << 32))) },
                        else => error.InvalidLiteral,
                    };
                }
                return number_mod.Number.decode(words[0..word_count], context.number_width, context.number_signedness) catch return error.InvalidLiteral;
            }
            if (comptime T == Id) {
                const raw = try reader.readWord();
                return try context.idFromNumber(raw);
            }
            @compileError("Unsupported SPIR-V union operand type '" ++ @typeName(T) ++ "'");
        },
        .@"struct" => {
            return decodeComposite(context, reader, T, kind);
        },
        else => @compileError("Unsupported SPIR-V operand type '" ++ @typeName(T) ++ "'"),
    }
}

noinline fn decodeComposite(context: *Context, reader: *Reader, comptime T: type, comptime kind: enums.Kind) (Error || Allocator.Error)!T {
    switch (kind) {
        .pair_literal_integer_id_ref => {
            return .{
                .literal = try reader.readWord(),
                .id = try context.idFromNumber(try reader.readWord()),
            };
        },
        .pair_id_ref_literal_integer => {
            const id = try context.idFromNumber(try reader.readWord());
            return .{
                .id = id,
                .literal = try reader.readWord(),
            };
        },
        .pair_id_ref_id_ref => {
            const first = try context.idFromNumber(try reader.readWord());
            const second = try context.idFromNumber(try reader.readWord());
            return .{ .first = first, .second = second };
        },
        else => @compileError("Unsupported SPIR-V composite operand kind"),
    }
}

noinline fn decodeParameters(context: *Context, reader: *Reader, parameters: []const enums.BitParamInfo) (Error || Allocator.Error)![]const operand_types.BitParam {
    var result: std.ArrayList(operand_types.BitParam) = .empty;
    defer result.deinit(context.allocator);
    for (parameters) |parameter| {
        switch (parameter.kind) {
            .id => try result.append(context.allocator, .{ .id = try context.idFromNumber(try reader.readWord()) }),
            .literal_integer => try result.append(context.allocator, .{ .literal = try reader.readWord() }),
            .literal_float => {
                const raw = try reader.readWord();
                try result.append(context.allocator, .{ .float = @bitCast(raw) });
            },
            .literal_string => try result.append(context.allocator, .{ .string = try readString(context, reader) }),
            .value_enum => try result.append(context.allocator, .{ .literal = try reader.readWord() }),
        }
    }
    return try result.toOwnedSlice(context.allocator);
}

fn findValueEnumFlag(flags: []const enums.BitFlag, value: u32) ?*const enums.BitFlag {
    for (flags) |*flag| {
        if (flag.mask == value) return flag;
    }
    return null;
}

fn findBitFlag(flags: []const enums.BitFlag, mask: u32) ?*const enums.BitFlag {
    for (flags) |*flag| {
        if (flag.mask == mask) return flag;
    }
    return null;
}

fn readString(context: *Context, reader: *Reader) (Error || Allocator.Error)![]const u8 {
    var bytes: std.ArrayList(u8) = .empty;
    defer bytes.deinit(context.allocator);
    var terminated = false;
    while (!reader.atEnd()) {
        const word = try reader.readWord();
        var byte_index: usize = 0;
        while (byte_index < 4) : (byte_index += 1) {
            const byte: u8 = @truncate(word >> @intCast(byte_index * 8));
            if (byte == 0) {
                terminated = true;
                break;
            }
            try bytes.append(context.allocator, byte);
        }
        if (terminated) break;
    }
    if (!terminated) return error.UnterminatedString;
    return try bytes.toOwnedSlice(context.allocator);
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
