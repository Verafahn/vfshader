//! SPIR-V binary encoding, decoding, validation, and inline assembly helpers.
//!
//! The symbolic representation is generated from the official Khronos SPIR-V
//! JSON grammar. See `docs/spirv.md` for the complete documentation.

const instruction_mod = @import("generated/instruction.zig");
const assemble_mod = @import("assemble.zig");
const decode_mod = @import("decode.zig");
const opcodes_mod = @import("generated/opcodes.zig");
const operand_kinds_mod = @import("generated/operand_kinds.zig");
const binary_mod = @import("binary.zig");
const text_mod = @import("text.zig");
const validate_mod = @import("validate.zig");
const id_mod = @import("id.zig");
const number_mod = @import("number.zig");
const operand_types_mod = @import("operand_types.zig");
const asm_mod = @import("asm.zig");

/// A symbolic SPIR-V instruction.
pub const Instruction = instruction_mod.Instruction;

/// Alias for [`Instruction`], matching SPIR-V assembly terminology.
pub const SpirvCode = Instruction;

/// A SPIR-V identifier.
pub const Id = id_mod.Id;

/// A context-dependent numeric literal.
pub const Number = number_mod.Number;

/// Shared operand payload types used by generated declarations.
pub const operand_types = operand_types_mod;

/// Inline SPIR-V assembly wrappers.
pub const inline_asm = asm_mod;

/// Instruction and operand metadata generated from the SPIR-V grammar.
pub const opcodes = opcodes_mod;

/// Operand enumerations generated from the SPIR-V grammar.
pub const operand_kinds = operand_kinds_mod;

/// SPIR-V binary header helpers.
pub const binary = binary_mod;

/// Encodes symbolic instructions into a SPIR-V word stream.
pub const assemble = assemble_mod.assemble;

/// Encodes symbolic instructions into a little-endian SPIR-V binary.
pub const assembleBytes = assemble_mod.assembleBytes;

/// Options controlling SPIR-V encoding.
pub const Options = assemble_mod.Options;

/// A decoded SPIR-V module.
pub const Module = decode_mod.Module;

/// Decodes a SPIR-V word stream into symbolic instructions.
pub const decode = decode_mod.decode;

/// Decodes a little-endian SPIR-V binary into symbolic instructions.
pub const decodeBytes = decode_mod.decodeBytes;

/// Options controlling SPIR-V decoding.
pub const DecodeOptions = decode_mod.Options;

/// Validates the structure and identifiers of a symbolic module.
pub const validate = validate_mod.validate;

/// Formats one instruction as SPIR-V assembly.
pub const formatInstruction = text_mod.formatInstruction;

/// Formats instructions as SPIR-V assembly.
pub const format = text_mod.formatAll;

test {
    _ = @import("generated/instruction.zig");
    _ = @import("sample_test.zig");
}
