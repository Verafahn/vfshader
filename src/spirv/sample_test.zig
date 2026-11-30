const std = @import("std");
const spirv = @import("root.zig");
const enums = @import("generated/operand_kinds.zig");

const Instruction = spirv.Instruction;

test "assemble the example compute shader" {
    const code = [_]Instruction{
        .OpCapability(.Shader),
        .OpMemoryModel(.Logical, .GLSL450),
        .OpEntryPoint(.GLCompute, .main, "main"),
        .OpExecutionMode(.main, enums.ExecutionMode.localSize(1, 1, 1)),
        .OpTypeVoid(.void),
        .OpTypeFloat(.f32, 32),
        .OpTypeVector(.v4, .f32, 4),
        .OpTypeFunction(.@"fn", .void),
        .OpTypePointer(.p_in, .Input, .v4),
        .OpTypePointer(.p_out, .Output, .v4),
        .OpVariable(.a, .p_in, .Input),
        .OpVariable(.b, .p_in, .Input),
        .OpVariable(.c, .p_out, .Output),
        .OpFunction(.main, .void, .None, .@"fn"),
        .OpLabel(.entry),
        .OpLoad(.va, .v4, .a),
        .OpLoad(.vb, .v4, .b),
        .OpFAdd(.vc, .v4, .va, .vb),
        .OpStore(.c, .vc),
        .OpReturn,
        .OpFunctionEnd,
    };

    try spirv.validate(std.testing.allocator, &code);
    const words = try spirv.assemble(std.testing.allocator, &code, .{});
    defer std.testing.allocator.free(words);

    try std.testing.expectEqual(@as(u32, 0x0723_0203), words[0]);
    try std.testing.expectEqual(@as(u32, 0x0001_0300), words[1]);

    var module = try spirv.decode(std.testing.allocator, words, .{});
    defer module.deinit();
    try spirv.validate(std.testing.allocator, module.instructions);
    try std.testing.expectEqual(code.len, module.instructions.len);

    const roundtrip = try spirv.assemble(std.testing.allocator, module.instructions, .{});
    defer std.testing.allocator.free(roundtrip);
    try std.testing.expectEqualSlices(u32, words, roundtrip);

    const assembly = try spirv.format(std.testing.allocator, module.instructions);
    defer std.testing.allocator.free(assembly);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "OpEntryPoint GLCompute %main \"main\"") != null);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "%v4 = ") != null);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "OpFAdd %") != null);

    const bytes = try spirv.assembleBytes(std.testing.allocator, &code, .{});
    defer std.testing.allocator.free(bytes);
    var from_bytes = try spirv.decodeBytes(std.testing.allocator, bytes, .{});
    defer from_bytes.deinit();
    try std.testing.expectEqual(code.len, from_bytes.instructions.len);

    var numeric = try spirv.decode(std.testing.allocator, words, .{ .id_mode = .numeric });
    defer numeric.deinit();
    const numeric_roundtrip = try spirv.assemble(std.testing.allocator, numeric.instructions, .{});
    defer std.testing.allocator.free(numeric_roundtrip);
    try std.testing.expectEqualSlices(u32, words, numeric_roundtrip);
}

test "constants round-trip with their declared widths" {
    const code = [_]Instruction{
        .OpCapability(.Shader),
        .OpMemoryModel(.Logical, .GLSL450),
        .OpTypeFloat(.f32, 32),
        .OpTypeInt(.u64, 64, 0),
        .OpTypeInt(.i32, 32, 1),
        .OpConstant(.f, .f32, 1.5),
        .OpConstant(.big, .u64, 0x1234_5678_9abc_def0),
        .OpConstant(.neg, .i32, -5),
    };

    try spirv.validate(std.testing.allocator, &code);
    const words = try spirv.assemble(std.testing.allocator, &code, .{});
    defer std.testing.allocator.free(words);

    var module = try spirv.decode(std.testing.allocator, words, .{});
    defer module.deinit();
    try spirv.validate(std.testing.allocator, module.instructions);

    const roundtrip = try spirv.assemble(std.testing.allocator, module.instructions, .{});
    defer std.testing.allocator.free(roundtrip);
    try std.testing.expectEqualSlices(u32, words, roundtrip);

    const assembly = try spirv.format(std.testing.allocator, module.instructions);
    defer std.testing.allocator.free(assembly);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "1.5") != null);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "1311768467463790320") != null);
    try std.testing.expect(std.mem.indexOf(u8, assembly, "-5") != null);
}

test "variadic constructors normalize tuples" {
    const entry_point = Instruction.OpEntryPointFull(.GLCompute, .main, "main", .{ .a, .b });
    try std.testing.expectEqual(@as(usize, 2), entry_point.entry_point.interface.len);

    const phi = Instruction.OpPhiFull(.value, .v4, .{
        .{ .a, .label_a },
        .{ .b, .label_b },
    });
    try std.testing.expectEqual(@as(usize, 2), phi.phi.variable_parent.len);
}

test "inline assembly support status" {
    try std.testing.expectEqual(spirv.inline_asm.Status.implemented, spirv.inline_asm.status(.OpFAdd));
    try std.testing.expectEqual(spirv.inline_asm.Status.implemented, spirv.inline_asm.status(.OpDPdx));
    try std.testing.expectEqual(spirv.inline_asm.Status.todo, spirv.inline_asm.status(.OpCapability));
}

test "validate rejects an empty module" {
    try std.testing.expectError(error.EmptyModule, spirv.validate(std.testing.allocator, &.{}));
}

test "validate rejects duplicate result identifiers" {
    const code = [_]Instruction{
        .OpCapability(.Shader),
        .OpMemoryModel(.Logical, .GLSL450),
        .OpTypeVoid(.void),
        .OpTypeBool(.void),
    };
    try std.testing.expectError(error.DuplicateResultId, spirv.validate(std.testing.allocator, &code));
}

test "validate rejects a missing block terminator" {
    const code = [_]Instruction{
        .OpCapability(.Shader),
        .OpMemoryModel(.Logical, .GLSL450),
        .OpTypeVoid(.void),
        .OpTypeFunction(.@"fn", .void),
        .OpFunction(.main, .void, .None, .@"fn"),
        .OpLabel(.entry),
        .OpFunctionEnd,
    };
    try std.testing.expectError(error.MissingTerminator, spirv.validate(std.testing.allocator, &code));
}

test "validate rejects an undefined entry point" {
    const code = [_]Instruction{
        .OpCapability(.Shader),
        .OpMemoryModel(.Logical, .GLSL450),
        .OpEntryPoint(.GLCompute, .main, "main"),
    };
    try std.testing.expectError(error.UndefinedId, spirv.validate(std.testing.allocator, &code));
}
