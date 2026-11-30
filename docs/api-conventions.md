# API conventions

## Naming

| Kind | Convention | Example |
| --- | --- | --- |
| Variables, constants, parameters, fields | snake_case | `staged_length`, `record_size` |
| Functions | lowerCamelCase | `assembleBytes`, `locationCount` |
| Types and functions returning types | UpperCamelCase | `Matrix`, `Vertex`, `LoadType` |

SPIR-V instruction constructors use the specification mnemonic
(`OpFAdd`, `OpEntryPoint`) because they mirror the SPIR-V assembly syntax.

## Documentation

Public declarations use the following documentation blocks when applicable:

```zig
/// Summary.
///
/// # Arguments
/// - `name`: Description.
///
/// # Return
/// Description.
///
/// # Note
/// Usage constraints.
///
/// # CompileError
/// Compile-time checks.
///
/// # Panic
/// Runtime assertions.
```

Blocks that do not apply are omitted. Information is placed in the most
specific block instead of being repeated in the summary.

## Code organization

- A type and its associated functions live in the same container.
- Fields are declared before functions.
- Functions are single-purpose and placed in the container they belong to.
- Long types own a dedicated file.
- Re-exported declarations use a private module import:

```zig
const matrix_mod = @import("math/matrix.zig");
pub const Matrix = matrix_mod.Matrix;
```

## Generated code

Files under `src/spirv/generated/` are produced by `tools/generate.zig`; do not
edit them manually. See [Code generation](code-generation.md).
