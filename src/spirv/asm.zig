//! Inline SPIR-V assembly wrappers.
//!
//! The wrappers in this module emit instructions that the Zig language cannot
//! express directly. They are only available when compiling for SPIR-V; using
//! them on a host target is a compile error.
//!
//! Many SPIR-V instructions are already emitted by ordinary Zig code (for
//! example `+` on `@Vector` values). Instructions that have no language-level
//! equivalent are exposed here. Wrappers that are not implemented report a
//! TODO through [`unsupported`].

const std = @import("std");
const target = @import("target.zig");
const opcodes = @import("generated/opcodes.zig");

/// Reports a compile error when the current target is not SPIR-V.
pub inline fn requireSpirv(comptime name: []const u8) void {
    if (comptime !target.isSpirv()) {
        @compileError(name ++ " is only available when targeting SPIR-V");
    }
}

/// Reports that no inline assembly wrapper exists for `opcode`.
pub inline fn unsupported(comptime opcode: opcodes.Opcode) noreturn {
    @compileError("TODO: no inline SPIR-V assembly wrapper for " ++ @tagName(opcode));
}

/// The SPIR-V instructions with an inline assembly wrapper in this module.
pub const implemented_opcodes = [_]opcodes.Opcode{
    .OpFAdd,
    .OpFSub,
    .OpFMul,
    .OpFDiv,
    .OpFNegate,
    .OpVectorTimesScalar,
    .OpDot,
    .OpDPdx,
    .OpDPdy,
    .OpLoad,
    .OpStore,
};

/// The inline assembly support status of an instruction.
pub const Status = enum {
    /// A wrapper exists in this module.
    implemented,
    /// No wrapper exists yet.
    todo,
};

/// Returns whether an inline assembly wrapper exists for `opcode`.
pub inline fn isImplemented(comptime opcode: opcodes.Opcode) bool {
    inline for (implemented_opcodes) |candidate| {
        if (candidate == opcode) return true;
    }
    return false;
}

/// Returns the inline assembly support status of `opcode`.
pub inline fn status(comptime opcode: opcodes.Opcode) Status {
    return if (isImplemented(opcode)) .implemented else .todo;
}

/// Reports a TODO when no inline assembly wrapper exists for `opcode`.
pub inline fn requireWrapper(comptime opcode: opcodes.Opcode) void {
    if (comptime !isImplemented(opcode)) {
        @compileError("TODO: no inline SPIR-V assembly wrapper for " ++ @tagName(opcode));
    }
}

/// Emits `OpFAdd` for a float scalar or vector.
pub inline fn fAdd(a: anytype, b: @TypeOf(a)) @TypeOf(a) {
    requireSpirv("spirv.asm.fAdd");
    const T = @TypeOf(a);
    if (comptime !isFloatScalarOrVector(T)) @compileError("fAdd expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpFAdd %T %a %b
        : [ret] "" (-> T),
        : [T] "t" (T),
          [a] "" (a),
          [b] "" (b),
    );
}

/// Emits `OpFSub` for a float scalar or vector.
pub inline fn fSub(a: anytype, b: @TypeOf(a)) @TypeOf(a) {
    requireSpirv("spirv.asm.fSub");
    const T = @TypeOf(a);
    if (comptime !isFloatScalarOrVector(T)) @compileError("fSub expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpFSub %T %a %b
        : [ret] "" (-> T),
        : [T] "t" (T),
          [a] "" (a),
          [b] "" (b),
    );
}

/// Emits `OpFMul` for a float scalar or vector.
pub inline fn fMul(a: anytype, b: @TypeOf(a)) @TypeOf(a) {
    requireSpirv("spirv.asm.fMul");
    const T = @TypeOf(a);
    if (comptime !isFloatScalarOrVector(T)) @compileError("fMul expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpFMul %T %a %b
        : [ret] "" (-> T),
        : [T] "t" (T),
          [a] "" (a),
          [b] "" (b),
    );
}

/// Emits `OpFDiv` for a float scalar or vector.
pub inline fn fDiv(a: anytype, b: @TypeOf(a)) @TypeOf(a) {
    requireSpirv("spirv.asm.fDiv");
    const T = @TypeOf(a);
    if (comptime !isFloatScalarOrVector(T)) @compileError("fDiv expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpFDiv %T %a %b
        : [ret] "" (-> T),
        : [T] "t" (T),
          [a] "" (a),
          [b] "" (b),
    );
}

/// Emits `OpFNegate` for a float scalar or vector.
pub inline fn fNegate(a: anytype) @TypeOf(a) {
    requireSpirv("spirv.asm.fNegate");
    const T = @TypeOf(a);
    if (comptime !isFloatScalarOrVector(T)) @compileError("fNegate expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpFNegate %T %a
        : [ret] "" (-> T),
        : [T] "t" (T),
          [a] "" (a),
    );
}

/// Emits `OpVectorTimesScalar`.
pub inline fn vectorTimesScalar(vector: anytype, scalar: ScalarOf(@TypeOf(vector))) @TypeOf(vector) {
    requireSpirv("spirv.asm.vectorTimesScalar");
    const T = @TypeOf(vector);
    if (comptime !isFloatVector(T)) @compileError("vectorTimesScalar expects a float vector");
    return asm volatile (
        \\%ret = OpVectorTimesScalar %T %vector %scalar
        : [ret] "" (-> T),
        : [T] "t" (T),
          [vector] "" (vector),
          [scalar] "" (scalar),
    );
}

/// Emits `OpDot`.
pub inline fn dot(a: anytype, b: @TypeOf(a)) ScalarOf(@TypeOf(a)) {
    requireSpirv("spirv.asm.dot");
    const T = @TypeOf(a);
    if (comptime !isFloatVector(T)) @compileError("dot expects a float vector");
    const Scalar = ScalarOf(T);
    return asm volatile (
        \\%ret = OpDot %S %a %b
        : [ret] "" (-> Scalar),
        : [S] "t" (Scalar),
          [a] "" (a),
          [b] "" (b),
    );
}

/// Emits `OpDPdx` for a float scalar or vector.
pub inline fn dpdx(value: anytype) @TypeOf(value) {
    requireSpirv("spirv.asm.dpdx");
    const T = @TypeOf(value);
    if (comptime !isFloatScalarOrVector(T)) @compileError("dpdx expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpDPdx %T %value
        : [ret] "" (-> T),
        : [T] "t" (T),
          [value] "" (value),
    );
}

/// Emits `OpDPdy` for a float scalar or vector.
pub inline fn dpdy(value: anytype) @TypeOf(value) {
    requireSpirv("spirv.asm.dpdy");
    const T = @TypeOf(value);
    if (comptime !isFloatScalarOrVector(T)) @compileError("dpdy expects a float scalar or vector");
    return asm volatile (
        \\%ret = OpDPdy %T %value
        : [ret] "" (-> T),
        : [T] "t" (T),
          [value] "" (value),
    );
}

/// Emits `OpLoad` for a pointer.
pub inline fn load(pointer: anytype) @TypeOf(pointer.*) {
    requireSpirv("spirv.asm.load");
    const T = @TypeOf(pointer.*);
    return asm volatile (
        \\%ret = OpLoad %T %pointer
        : [ret] "" (-> T),
        : [T] "t" (T),
          [pointer] "" (pointer),
    );
}

/// Emits `OpStore` for a pointer and value.
pub inline fn store(pointer: anytype, value: @TypeOf(pointer.*)) void {
    requireSpirv("spirv.asm.store");
    asm volatile (
        \\OpStore %pointer %value
        :
        : [pointer] "" (pointer),
          [value] "" (value),
    );
}

/// Re-exports `std.spirv.imageSampleImplicitLod`.
pub inline fn imageSampleImplicitLod(sampled_image: anytype, coordinate: anytype) @TypeOf(std.spirv.imageSampleImplicitLod(sampled_image, coordinate)) {
    requireSpirv("spirv.asm.imageSampleImplicitLod");
    return std.spirv.imageSampleImplicitLod(sampled_image, coordinate);
}

/// Re-exports `std.spirv.imageQuerySize`.
pub inline fn imageQuerySize(image: anytype) @TypeOf(std.spirv.imageQuerySize(image)) {
    requireSpirv("spirv.asm.imageQuerySize");
    return std.spirv.imageQuerySize(image);
}

/// Re-exports `std.spirv.imageWrite`.
pub inline fn imageWrite(image: anytype, comptime T: type, coordinate: anytype, texel: anytype) void {
    requireSpirv("spirv.asm.imageWrite");
    std.spirv.imageWrite(image, T, coordinate, texel);
}

/// Re-exports `std.spirv.specConst`.
pub inline fn specConst(comptime T: type, comptime default_value: T, comptime spec_id: u32) T {
    requireSpirv("spirv.asm.specConst");
    return std.spirv.specConst(T, default_value, spec_id);
}

/// Re-exports `std.spirv.controlBarrier`.
pub inline fn controlBarrier(comptime scope: std.spirv.Scope, comptime semantics: std.spirv.MemorySemantics) void {
    requireSpirv("spirv.asm.controlBarrier");
    std.spirv.controlBarrier(scope, semantics);
}

/// Re-exports `std.spirv.memoryBarrier`.
pub inline fn memoryBarrier(comptime memory: std.spirv.Scope, comptime semantics: std.spirv.MemorySemantics) void {
    requireSpirv("spirv.asm.memoryBarrier");
    std.spirv.memoryBarrier(memory, semantics);
}

/// Re-exports `std.spirv.workgroupBarrier`.
pub inline fn workgroupBarrier() void {
    requireSpirv("spirv.asm.workgroupBarrier");
    std.spirv.workgroupBarrier();
}

/// Returns the scalar type of a scalar or vector type.
pub fn ScalarOf(comptime T: type) type {
    return switch (@typeInfo(T)) {
        .vector => |info| info.child,
        .float, .int => T,
        else => @compileError("Expected a scalar or vector type, found '" ++ @typeName(T) ++ "'"),
    };
}

fn isFloatScalarOrVector(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .float => |info| info.bits == 32 or info.bits == 64,
        .vector => |info| info.len >= 2 and info.len <= 4 and switch (@typeInfo(info.child)) {
            .float => |float_info| float_info.bits == 32 or float_info.bits == 64,
            else => false,
        },
        else => false,
    };
}

fn isFloatVector(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .vector => |info| info.len >= 2 and info.len <= 4 and switch (@typeInfo(info.child)) {
            .float => |float_info| float_info.bits == 32 or float_info.bits == 64,
            else => false,
        },
        else => false,
    };
}
