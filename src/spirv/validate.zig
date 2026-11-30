//! Structural and identifier legality checks for symbolic SPIR-V modules.

const std = @import("std");
const Allocator = std.mem.Allocator;

const instruction_mod = @import("generated/instruction.zig");
const opcodes = @import("generated/opcodes.zig");
const enums = @import("generated/operand_kinds.zig");
const id_mod = @import("id.zig");
const operand_types = @import("operand_types.zig");

/// A symbolic SPIR-V instruction.
pub const Instruction = instruction_mod.Instruction;

/// A SPIR-V identifier.
pub const Id = id_mod.Id;

/// Errors reported by [`validate`].
pub const Error = error{
    /// The module contains no instructions.
    EmptyModule,
    /// The module does not contain an `OpMemoryModel` instruction.
    MissingMemoryModel,
    /// The module contains more than one `OpMemoryModel` instruction.
    DuplicateMemoryModel,
    /// A result identifier is defined more than once.
    DuplicateResultId,
    /// An identifier is referenced but never defined.
    UndefinedId,
    /// An identifier is zero or empty.
    InvalidId,
    /// An `IdResultType` does not reference a type instruction.
    InvalidResultType,
    /// An instruction appears in the wrong module section.
    InvalidModuleLayout,
    /// A function or basic block is malformed.
    InvalidFunctionLayout,
    /// A basic block does not end with a terminator.
    MissingTerminator,
    /// A function is missing its `OpFunctionEnd`.
    UnclosedFunction,
    /// An entry point does not reference a function.
    InvalidEntryPoint,
    /// A variable uses an invalid storage class for its scope.
    InvalidStorageClass,
    /// A bit-enum operand contains an unknown bit.
    InvalidBitEnum,
    /// A value-enum operand contains an unknown enumerant.
    InvalidValueEnum,
    /// A parameterized operand has an inconsistent parameter count.
    InvalidParameterCount,
    /// An instruction payload does not match its operand metadata.
    InvalidOperandCount,
    /// A string literal contains an embedded NUL.
    InvalidString,
};

const IdTable = struct {
    names: std.StringHashMap(usize),
    numbers: std.AutoHashMap(u32, usize),

    fn init(allocator: Allocator) IdTable {
        return .{
            .names = std.StringHashMap(usize).init(allocator),
            .numbers = std.AutoHashMap(u32, usize).init(allocator),
        };
    }

    fn deinit(self: *IdTable) void {
        self.names.deinit();
        self.numbers.deinit();
    }

    fn put(self: *IdTable, id: Id, index: usize) (Error || Allocator.Error)!void {
        switch (id) {
            .name => |name| {
                if (name.len == 0) return error.InvalidId;
                if (self.names.contains(name)) return error.DuplicateResultId;
                try self.names.put(name, index);
            },
            .num => |number| {
                if (number == 0) return error.InvalidId;
                if (self.numbers.contains(number)) return error.DuplicateResultId;
                try self.numbers.put(number, index);
            },
        }
    }

    fn get(self: *const IdTable, id: Id) ?usize {
        return switch (id) {
            .name => |name| self.names.get(name),
            .num => |number| self.numbers.get(number),
        };
    }
};

/// Validates the structural and identifier rules of a symbolic module.
pub fn validate(allocator: Allocator, instructions: []const Instruction) (Error || Allocator.Error)!void {
    if (instructions.len == 0) return error.EmptyModule;

    var table = IdTable.init(allocator);
    defer table.deinit();

    for (instructions, 0..) |instruction, index| {
        if (resultIdOf(instruction)) |id| {
            try table.put(id, index);
        }
    }

    var in_function = false;
    var block_open = false;
    var block_terminated = true;
    var expect_label = false;
    var saw_memory_model = false;
    var memory_model_count: usize = 0;
    var saw_type = false;
    var saw_function = false;
    var saw_entry_point = false;
    var first_instruction = true;
    var entry_functions: std.ArrayList(Id) = .empty;
    defer entry_functions.deinit(allocator);

    for (instructions) |instruction| {
        @setEvalBranchQuota(1_000_000);
        switch (instruction) {
            inline else => |payload, tag| {
                const info = opcodes.infoForTag(@backingInt(tag));
                const Payload = @TypeOf(payload);
                if (Payload != void) {
                    const fields = @typeInfo(Payload).@"struct";
                    if (fields.field_types.len != info.operands.len) return error.InvalidOperandCount;
                }

                const name = info.name;
                const is_capability = comptime std.mem.eql(u8, name, "OpCapability");
                const is_memory_model = comptime std.mem.eql(u8, name, "OpMemoryModel");
                const is_entry_point = comptime std.mem.eql(u8, name, "OpEntryPoint");
                const is_execution_mode = comptime (std.mem.eql(u8, name, "OpExecutionMode") or std.mem.eql(u8, name, "OpExecutionModeId"));
                const is_type = comptime std.mem.startsWith(u8, name, "OpType");
                const is_function = comptime std.mem.eql(u8, name, "OpFunction");
                const is_function_end = comptime std.mem.eql(u8, name, "OpFunctionEnd");
                const is_function_parameter = comptime std.mem.eql(u8, name, "OpFunctionParameter");
                const is_label = comptime std.mem.eql(u8, name, "OpLabel");
                const is_variable = comptime std.mem.eql(u8, name, "OpVariable");
                const is_terminator = comptime isTerminator(name);

                if (first_instruction) {
                    if (!is_capability) return error.InvalidModuleLayout;
                    first_instruction = false;
                }

                if (is_capability) {
                    if (saw_memory_model or saw_type or saw_function or in_function) return error.InvalidModuleLayout;
                } else if (std.mem.eql(u8, name, "OpExtension") or std.mem.eql(u8, name, "OpExtInstImport")) {
                    if (saw_memory_model or saw_type or saw_function or in_function) return error.InvalidModuleLayout;
                } else if (is_memory_model) {
                    if (in_function or saw_type or saw_function) return error.InvalidModuleLayout;
                    memory_model_count += 1;
                    if (memory_model_count > 1) return error.DuplicateMemoryModel;
                    saw_memory_model = true;
                } else if (comptime is_entry_point) {
                    if (!saw_memory_model or in_function or saw_type or saw_function) return error.InvalidModuleLayout;
                    saw_entry_point = true;
                    try entry_functions.append(allocator, payload.entry_point);
                    if (payload.name.len == 0) return error.InvalidEntryPoint;
                } else if (is_execution_mode) {
                    if (!saw_memory_model or in_function) return error.InvalidModuleLayout;
                } else if (is_type) {
                    if (in_function or !saw_memory_model or saw_function) return error.InvalidModuleLayout;
                    saw_type = true;
                } else if (comptime is_variable) {
                    if (in_function) {
                        if (payload.storage_class != .Function) return error.InvalidStorageClass;
                        if (expect_label) return error.InvalidFunctionLayout;
                        if (block_terminated) return error.InvalidFunctionLayout;
                    } else {
                        if (payload.storage_class == .Function) return error.InvalidStorageClass;
                        if (saw_function) return error.InvalidModuleLayout;
                        if (!saw_memory_model) return error.InvalidModuleLayout;
                    }
                } else if (is_function) {
                    if (in_function or !saw_memory_model) return error.InvalidModuleLayout;
                    saw_function = true;
                    in_function = true;
                    block_open = false;
                    block_terminated = true;
                    expect_label = true;
                } else if (is_function_end) {
                    if (!in_function) return error.InvalidFunctionLayout;
                    if (!block_open) return error.InvalidFunctionLayout;
                    if (!block_terminated) return error.MissingTerminator;
                    in_function = false;
                    block_open = false;
                    block_terminated = true;
                } else if (is_function_parameter) {
                    if (!in_function or !expect_label) return error.InvalidFunctionLayout;
                } else if (is_label) {
                    if (!in_function) return error.InvalidFunctionLayout;
                    if (block_open and !block_terminated) return error.MissingTerminator;
                    block_open = true;
                    block_terminated = false;
                    expect_label = false;
                } else if (in_function) {
                    if (expect_label) return error.InvalidFunctionLayout;
                    if (block_terminated) return error.InvalidFunctionLayout;
                    if (is_terminator) block_terminated = true;
                } else if (saw_function) {
                    return error.InvalidModuleLayout;
                }

                if (comptime Payload != void) {
                    try checkAllFields(&table, instructions, @backingInt(tag), payload);
                }

                if (comptime is_entry_point) {
                    const definition = table.get(payload.entry_point) orelse return error.UndefinedId;
                    if (!isFunctionDefinition(instructions[definition])) return error.InvalidEntryPoint;
                    for (payload.interface) |interface_id| {
                        const interface_definition = table.get(interface_id) orelse return error.UndefinedId;
                        if (!isVariableDefinition(instructions[interface_definition])) return error.InvalidEntryPoint;
                    }
                } else if (comptime is_execution_mode) {
                    const definition = table.get(payload.entry_point) orelse return error.UndefinedId;
                    if (!isFunctionDefinition(instructions[definition])) return error.InvalidEntryPoint;
                } else if (comptime std.mem.eql(u8, name, "OpFunctionCall")) {
                    const definition = table.get(payload.function) orelse return error.UndefinedId;
                    if (!isFunctionDefinition(instructions[definition])) return error.InvalidEntryPoint;
                }
            },
        }
    }

    if (!saw_memory_model) return error.MissingMemoryModel;
    if (in_function) return error.UnclosedFunction;
    if (saw_entry_point and !saw_function) return error.InvalidEntryPoint;

    for (entry_functions.items) |function_id| {
        const definition = table.get(function_id) orelse return error.UndefinedId;
        if (!isFunctionDefinition(instructions[definition])) return error.InvalidEntryPoint;
    }
}

fn checkAllFields(table: *const IdTable, instructions: []const Instruction, comptime tag_index: u16, payload: anytype) (Error || Allocator.Error)!void {
    const info = &opcodes.infos[tag_index];
    const fields = @typeInfo(@TypeOf(payload)).@"struct";
    inline for (info.operands, 0..) |operand, index| {
        try checkField(table, instructions, operand.kind, @field(payload, fields.field_names[index]));
    }
}

fn checkField(table: *const IdTable, instructions: []const Instruction, comptime kind: enums.Kind, value: anytype) (Error || Allocator.Error)!void {
    if (comptime kind == .literal_string) {
        switch (@typeInfo(@TypeOf(value))) {
            .optional => if (value) |inner| {
                if (std.mem.indexOfScalar(u8, inner, 0) != null) return error.InvalidString;
            },
            else => if (std.mem.indexOfScalar(u8, value, 0) != null) return error.InvalidString,
        }
        return;
    }
    switch (@typeInfo(@TypeOf(value))) {
        .optional => if (value) |inner| try checkField(table, instructions, kind, inner),
        .pointer => |pointer| {
            if (pointer.size == .slice) {
                for (value) |item| try checkField(table, instructions, kind, item);
            } else {
                try checkValue(table, instructions, kind, value);
            }
        },
        else => try checkValue(table, instructions, kind, value),
    }
}

fn checkValue(table: *const IdTable, instructions: []const Instruction, comptime kind: enums.Kind, value: anytype) (Error || Allocator.Error)!void {
    const T = @TypeOf(value);

    if (comptime isValueEnumWrapper(T)) {
        const flags = enums.valueEnumFlagsOf(kind);
        const raw = @backingInt(value.value);
        var found = false;
        for (flags) |flag| {
            if (flag.mask == raw) {
                found = true;
                break;
            }
        }
        if (!found) return error.InvalidValueEnum;
        const params = value.parameterSlice();
        if (params.len != @as(usize, value.param_count)) return error.InvalidParameterCount;
        for (params) |parameter| {
            if (parameter == .id) try checkId(table, parameter.id);
        }
        return;
    }

    if (comptime isBitEnumWrapper(T)) {
        const flags = enums.flagsOf(kind);
        const params = value.parameterSlice();
        if (params.len != @as(usize, value.param_count)) return error.InvalidParameterCount;
        var bit: u5 = 0;
        while (true) : (bit += 1) {
            const bit_mask: u32 = @as(u32, 1) << bit;
            if (bit_mask > value.mask) break;
            if (value.mask & bit_mask == 0) continue;
            var found = false;
            for (flags) |flag| {
                if (flag.mask == bit_mask) {
                    found = true;
                    break;
                }
            }
            if (!found) return error.InvalidBitEnum;
            if (bit == 31) break;
        }
        for (params) |parameter| {
            if (parameter == .id) try checkId(table, parameter.id);
        }
        return;
    }

    switch (kind) {
        .id_result => {},
        .id_result_type => {
            const definition = table.get(value) orelse return error.UndefinedId;
            if (!isTypeDefinition(instructions[definition])) return error.InvalidResultType;
        },
        .id_ref, .id_scope, .id_memory_semantics => try checkId(table, value),
        .pair_literal_integer_id_ref => try checkId(table, value.id),
        .pair_id_ref_literal_integer => try checkId(table, value.id),
        .pair_id_ref_id_ref => {
            try checkId(table, value.first);
            try checkId(table, value.second);
        },
        else => {},
    }
}

fn checkId(table: *const IdTable, id: Id) Error!void {
    _ = table.get(id) orelse return error.UndefinedId;
}

noinline fn resultIdOf(instruction: Instruction) ?Id {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |payload, tag| {
            const Payload = @TypeOf(payload);
            if (Payload == void) return null;
            const info = opcodes.infoForTag(@backingInt(tag));
            const fields = @typeInfo(Payload).@"struct";
            inline for (info.operands, 0..) |operand, index| {
                if (operand.kind == .id_result) {
                    return @field(payload, fields.field_names[index]);
                }
            }
            return null;
        },
    }
}

fn isTerminator(name: []const u8) bool {
    const terminators = [_][]const u8{
        "OpBranch",
        "OpBranchConditional",
        "OpSwitch",
        "OpKill",
        "OpReturn",
        "OpReturnValue",
        "OpUnreachable",
        "OpTerminateInvocation",
        "OpIgnoreIntersectionKHR",
        "OpTerminateRayKHR",
        "OpEmitMeshTasksEXT",
    };
    for (terminators) |terminator| {
        if (std.mem.eql(u8, name, terminator)) return true;
    }
    return false;
}

noinline fn isTypeDefinition(instruction: Instruction) bool {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |_, tag| {
            const info = opcodes.infoForTag(@backingInt(tag));
            return std.mem.startsWith(u8, info.name, "OpType");
        },
    }
}

noinline fn isFunctionDefinition(instruction: Instruction) bool {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |_, tag| {
            const info = opcodes.infoForTag(@backingInt(tag));
            return std.mem.eql(u8, info.name, "OpFunction");
        },
    }
}

noinline fn isVariableDefinition(instruction: Instruction) bool {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |_, tag| {
            const info = opcodes.infoForTag(@backingInt(tag));
            return std.mem.eql(u8, info.name, "OpVariable");
        },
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
