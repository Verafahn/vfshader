# SPIR-V tools

The `spirv` module provides a symbolic representation of every SPIR-V
instruction, generated from `data/spirv.core.grammar.json`, plus assembly,
disassembly, text formatting, and validation.

## Symbolic instructions

`Instruction` is a `union(enum)`. Instructions without operands are void union
fields; instructions with operands use a generated constructor:

```zig
const spirv = @import("spirv");

const code = [_]spirv.Instruction{
    .OpCapability(.Shader),
    .OpMemoryModel(.Logical, .GLSL450),
    .OpEntryPoint(.GLCompute, .main, "main"),
    .OpExecutionMode(.main, spirv.operand_kinds.ExecutionMode.localSize(1, 1, 1)),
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
```

### Constructor conventions

- Result identifiers come before result types.
- Symbolic identifiers are enum literals (`.main`, `.void`, `.v4`).
- Enum literals that are Zig keywords must be quoted, for example `.@"fn"`.
- Enumerant operands use the generated enum types.
- Optional and variadic trailing operands are omitted from the base
  constructor. Use the generated `OpXFull` constructor to pass them.
- `OpExecutionMode` and `OpDecorate` use wrapper types for enumerants that
  consume parameters, for example `ExecutionMode.localSize(...)` or
  `Decoration.location(0)`.
- `Opcode` values are the numeric SPIR-V opcodes.

Generated constructors live in `src/spirv/generated/instruction.zig`;
enumerations and operand metadata live in
`src/spirv/generated/operand_kinds.zig`; opcode metadata lives in
`src/spirv/generated/opcodes.zig`.

## Encoding and decoding

```zig
const words = try spirv.assemble(allocator, &code, .{});
const bytes = try spirv.assembleBytes(allocator, &code, .{});

var module = try spirv.decode(allocator, words, .{});
defer module.deinit();

var numeric = try spirv.decode(allocator, words, .{ .id_mode = .numeric });
defer numeric.deinit();
```

- `assemble` assigns numeric identifiers in definition order.
- `decode` assigns symbolic names based on the defining instruction
  (`.symbolic`) or preserves numeric identifiers (`.numeric`).
- Use `.numeric` when a byte-exact decode/encode round-trip is required.
  Symbolic decoding canonicalizes identifiers, which keeps modules equivalent
  but may renumber identifiers.
- The decoder consumes context-dependent literals using `OpTypeInt` and
  `OpTypeFloat` declarations.

## Validation

```zig
try spirv.validate(allocator, module.instructions);
```

The validator checks:

- Identifier uniqueness and existence.
- `IdResultType` references actual type instructions.
- Module section ordering (capabilities, memory model, entry points, types,
  variables, functions).
- Function and basic-block structure, including required terminators.
- Entry points, execution modes, and function-call targets.
- Storage-class rules for global and function-local variables.
- Bit-enum bits, value-enum values, and parameterized operand counts.

## Text formatting

```zig
const text = try spirv.format(allocator, module.instructions);
```

The output uses SPIR-V assembly syntax and includes symbolic result identifiers.

## Inline assembly wrappers

`src/spirv/asm.zig` provides wrappers for instructions that Zig cannot emit
directly, including:

- `fAdd`, `fSub`, `fMul`, `fDiv`, `fNegate`
- `vectorTimesScalar`, `dot`
- `load`, `store`
- `controlBarrier`, `memoryBarrier`, `workgroupBarrier`

Using a wrapper outside a SPIR-V target is a compile error. Instructions
without a wrapper report a TODO through `unsupported(opcode)`.

## Command-line disassembler

`zig build` installs `spirv-dis` in `zig-out/bin`:

```sh
spirv-dis module.spv
```

The tool decodes, validates, and formats a SPIR-V binary. It exits with an
error when validation fails.

## Grammar source

The JSON grammar is vendored at `data/spirv.core.grammar.json`. The generator
and its outputs are described in [Code generation](code-generation.md).
