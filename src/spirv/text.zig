//! Human-readable SPIR-V assembly formatting for symbolic instructions.

const std = @import("std");
const Allocator = std.mem.Allocator;

const instruction_mod = @import("generated/instruction.zig");
const opcodes = @import("generated/opcodes.zig");
const enums = @import("generated/operand_kinds.zig");
const id_mod = @import("id.zig");
const operand_types = @import("operand_types.zig");
const number_mod = @import("number.zig");

/// A symbolic SPIR-V instruction.
pub const Instruction = instruction_mod.Instruction;

/// Formats `instruction` as one line of SPIR-V assembly.
pub noinline fn formatInstruction(writer: *std.Io.Writer, instruction: Instruction) std.Io.Writer.Error!void {
    @setEvalBranchQuota(1_000_000);
    switch (instruction) {
        inline else => |payload, tag| {
            const info = &opcodes.infos[@backingInt(tag)];
            const Payload = @TypeOf(payload);
            if (Payload == void) {
                try writer.writeAll(info.name);
                return;
            }
            const fields = @typeInfo(Payload).@"struct";
            inline for (info.operands, 0..) |operand, index| {
                if (operand.kind == .id_result) {
                    try writeId(writer, @field(payload, fields.field_names[index]));
                    try writer.writeAll(" = ");
                }
            }
            try writer.writeAll(info.name);
            inline for (info.operands, 0..) |operand, index| {
                if (operand.kind == .id_result) continue;
                try writeField(writer, operand.kind, @field(payload, fields.field_names[index]));
            }
        },
    }
}

/// Formats all `instructions` as SPIR-V assembly, separated by newlines.
pub fn formatAll(allocator: Allocator, instructions: []const Instruction) (Allocator.Error || std.Io.Writer.Error)![]u8 {
    var output: std.Io.Writer.Allocating = .init(allocator);
    defer output.deinit();
    for (instructions) |instruction| {
        try formatInstruction(&output.writer, instruction);
        try output.writer.writeByte('\n');
    }
    return allocator.dupe(u8, output.written());
}

noinline fn writeField(writer: *std.Io.Writer, comptime kind: enums.Kind, value: anytype) std.Io.Writer.Error!void {
    if (comptime kind == .literal_string) {
        switch (@typeInfo(@TypeOf(value))) {
            .optional => if (value) |inner| {
                try writer.writeByte(' ');
                try writeString(writer, inner);
            },
            else => {
                try writer.writeByte(' ');
                try writeString(writer, value);
            },
        }
        return;
    }
    switch (@typeInfo(@TypeOf(value))) {
        .optional => {
            if (value) |inner| {
                try writer.writeByte(' ');
                try writeValue(writer, kind, inner);
            }
        },
        .pointer => |pointer| {
            if (pointer.size == .slice) {
                for (value) |item| {
                    try writer.writeByte(' ');
                    try writeValue(writer, kind, item);
                }
            } else {
                try writer.writeByte(' ');
                try writeValue(writer, kind, value);
            }
        },
        else => {
            try writer.writeByte(' ');
            try writeValue(writer, kind, value);
        },
    }
}

noinline fn writeValue(writer: *std.Io.Writer, comptime kind: enums.Kind, value: anytype) std.Io.Writer.Error!void {
    const T = @TypeOf(value);
    switch (kind) {
        .id_result, .id_result_type, .id_ref, .id_scope, .id_memory_semantics => {
            try writeId(writer, value);
            return;
        },
        .literal_string => {
            try writeString(writer, value);
            return;
        },
        .literal_float => {
            try writer.print("{d}", .{value});
            return;
        },
        .literal_context_dependent_number => {
            try writer.print("{f}", .{value});
            return;
        },
        .literal_spec_constant_op_integer => {
            try writer.writeAll(@tagName(value));
            return;
        },
        else => {},
    }

    if (comptime isValueEnumWrapper(T)) {
        try writer.writeAll(@tagName(value.value));
        for (value.parameterSlice()) |parameter| {
            try writer.writeByte(' ');
            try writeParameter(writer, parameter);
        }
        return;
    }

    if (comptime isBitEnumWrapper(T)) {
        try writeBitMask(writer, kind, value.mask);
        for (value.parameterSlice()) |parameter| {
            try writer.writeByte(' ');
            try writeParameter(writer, parameter);
        }
        return;
    }

    switch (@typeInfo(T)) {
        .@"enum" => try writer.writeAll(@tagName(value)),
        .@"struct" => try writeComposite(writer, kind, value),
        .@"union" => try writer.print("{}", .{value}),
        .int => try writer.print("{d}", .{value}),
        .float => try writer.print("{d}", .{value}),
        else => @compileError("Unsupported SPIR-V operand value type '" ++ @typeName(T) ++ "'"),
    }
}

noinline fn writeComposite(writer: *std.Io.Writer, comptime kind: enums.Kind, value: anytype) std.Io.Writer.Error!void {
    switch (kind) {
        .pair_literal_integer_id_ref => {
            try writer.print("{d} ", .{value.literal});
            try writeId(writer, value.id);
        },
        .pair_id_ref_literal_integer => {
            try writeId(writer, value.id);
            try writer.print(" {d}", .{value.literal});
        },
        .pair_id_ref_id_ref => {
            try writeId(writer, value.first);
            try writer.writeByte(' ');
            try writeId(writer, value.second);
        },
        else => @compileError("Unsupported composite operand kind"),
    }
}

fn writeBitMask(writer: *std.Io.Writer, comptime kind: enums.Kind, mask: u32) std.Io.Writer.Error!void {
    if (mask == 0) {
        try writer.writeAll("None");
        return;
    }
    const flags = enums.flagsOf(kind);
    var first = true;
    var bit: u5 = 0;
    while (true) : (bit += 1) {
        const bit_mask: u32 = @as(u32, 1) << bit;
        if (bit_mask > mask) break;
        if (mask & bit_mask == 0) continue;
        for (flags) |flag| {
            if (flag.mask == bit_mask) {
                if (!first) try writer.writeByte('|');
                try writer.writeAll(flag.name);
                first = false;
                break;
            }
        }
        if (bit == 31) break;
    }
    if (first) {
        try writer.print("0x{X}", .{mask});
    }
}

fn writeParameter(writer: *std.Io.Writer, parameter: operand_types.BitParam) std.Io.Writer.Error!void {
    switch (parameter) {
        .id => |id| try writeId(writer, id),
        .literal => |value| try writer.print("{d}", .{value}),
        .float => |value| try writer.print("{d}", .{value}),
        .string => |value| try writeString(writer, value),
    }
}

fn writeId(writer: *std.Io.Writer, id: id_mod.Id) std.Io.Writer.Error!void {
    switch (id) {
        .name => |name| try writer.print("%{s}", .{name}),
        .num => |number| try writer.print("%{d}", .{number}),
    }
}

fn writeString(writer: *std.Io.Writer, string: []const u8) std.Io.Writer.Error!void {
    try writer.writeByte('"');
    for (string) |character| {
        switch (character) {
            '"' => try writer.writeAll("\\\""),
            '\\' => try writer.writeAll("\\\\"),
            '\n' => try writer.writeAll("\\n"),
            else => try writer.writeByte(character),
        }
    }
    try writer.writeByte('"');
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
