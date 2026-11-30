# Code generation

The SPIR-V declarations are generated from the official Khronos grammar:

- Input: `data/spirv.core.grammar.json` (from `SPIRV-Headers`).
- Generator: `tools/generate.zig`.
- Outputs: `src/spirv/generated/`.

## Running the generator

```sh
zig build generate
```

The generator reads and writes paths relative to the repository root, then
runs `zig fmt` on the generated directory. The output is committed to the
repository so consumers do not need to run the generator.

To update the grammar:

```sh
curl -L \
  https://raw.githubusercontent.com/KhronosGroup/SPIRV-Headers/main/include/spirv/unified1/spirv.core.grammar.json \
  -o data/spirv.core.grammar.json
zig build generate
```

## Outputs

### `operand_kinds.zig`

- `Kind`: one field per operand kind in grammar order.
- `Category`: `id`, `literal`, `value_enum`, `bit_enum`, or `composite`.
- Value enumerations (`Capability`, `ExecutionMode`, `Decoration`, ...) with
  `fromInt` and `nameOf`.
- Bit enumerations as structs with `mask` and parameter arrays. Parameterized
  flags get builder functions such as `ImageOperands.bias(...)`.
- Parameterized value enumerations (`ExecutionMode`, `Decoration`) as wrapper
  structs that carry their enumerant parameters.
- `flagsOf` and `valueEnumFlagsOf` metadata for encoding and decoding.

### `opcodes.zig`

- `Opcode`: numeric SPIR-V opcodes.
- `InstructionInfo`: mnemonic and ordered operand metadata.
- `infoForTag` (union tag index) and `infoForOpcode` (numeric opcode) lookups.

### `instruction.zig`

- `Instruction`: one union field per instruction, sorted by opcode.
- Generated constructors with result-before-result-type argument order.
- `OpXFull` constructors for optional and variadic operands.
- Compile-time test verifying the union tag count matches the metadata.

### `constructor_tests.zig`

Exhaustive compile-only tests for every generated constructor. The file is
referenced by `src/spirv/constructor_test.zig` and is excluded from the default
test suite to keep compiler memory usage bounded.

## Generator structure

`tools/generate.zig` is organized into:

- Grammar JSON structs and parsing.
- Operand-kind generation.
- Opcode and instruction metadata generation.
- Instruction union and constructor generation.
- Name and keyword escaping helpers.

Literal enum names that are not valid Zig identifiers are emitted with `@"..."`
syntax. Grammar names are converted to snake case for payload fields and
function parameters.

Generated files are not edited by hand.
