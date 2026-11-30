# Shared types and layouts

The `Vertex`, `Uniform`, and `Pipeline` helpers resolve host-side and
shader-side code from the same Zig type declarations.

## Allowed field types

A shared type may be built from:

- SPIR-V scalar types: `f16`, `f32`, `f64`, `i8`, `i16`, `i32`, `i64`,
  `u8`, `u16`, `u32`, `u64`.
- `@Vector(N, T)` with `2 <= N <= 4` (outside `extern struct`s).
- Fixed-size arrays.
- Structs and tuples.

`bool`, optionals, pointers, error unions, and arbitrary enums are rejected at
compile time.

## External types

`Vertex(T)` and `Uniform(T)` require `T` to be an `extern struct`; nested
structs must also be `extern struct`s. The host stages the Zig `extern struct`
layout, and the shader reads the same layout.

### Zig 0.17.1 restriction

Zig 0.17.1 rejects `@Vector` fields inside `extern struct`s because vectors
have no guaranteed in-memory representation. External types therefore encode
vectors and matrices as arrays:

| Shader-side view | Raw external representation |
| --- | --- |
| `Vector(T, N)`, `2 <= N <= 4` | `[N]T` |
| `Matrix(T, M, N)` | `[N][M]T` (columns of `M` rows) |

`Vertex.load()` and `Uniform.load()` return `View(T)`, which wraps those arrays
in the math types. Host code still passes the raw external type to `store`.

Example:

```zig
const vertex_type = extern struct {
    position: [4]f32,       // Vector(f32, 4) in the shader view
    color: [4]f32,          // Vector(f32, 4) in the shader view
};

const uniform_type = extern struct {
    mvp: [4][4]f32,         // Matrix(f32, 4, 4) in the shader view
};
```

## Host staging

- `Vertex(T).store(&vertices)` accepts `[]const T`.
- `Uniform(T).store(value)` accepts `T`.
- `Vertex(T).bytes()` and `Uniform(T).bytes()` return the staged little-endian
  bytes for uploading.
- `Vertex(T).attributes()` and `Uniform(T).attributes()` return per-leaf
  metadata: name, location, byte offset, size, and component format.

Staging uses fixed storage (`vertex.max_staging_bytes`, one MiB, for vertices)
and is not thread-safe.

## Pipeline interfaces

`Pipeline(Data, direction)` implements inter-stage data. `Data` may be a
struct, tuple, array, vector, or scalar. Use raw `@Vector`/array fields because
math matrix wrappers are not extern-compatible:

```zig
const StageData = struct {
    normal: @Vector(4, f32),
    color: @Vector(3, f32),
    tex_coor: @Vector(2, f32),
};

const PipelineOut = @import("vfshader").Pipeline(StageData, .out);
const PipelineIn = @import("vfshader").Pipeline(StageData, .in);
```

- `.in` loads values from input variables.
- `.out` returns a mirrored struct of pointers to output variables.
- `attributes()` and `locationCount()` provide host-side location metadata.

A module may use one pipeline interface per direction and at most 64 leaves.

## Shader resources

`vfshader.Sampler`, `vfshader.Image`, and `vfshader.SampledImage` are opaque
markers for shader-only resources. They cannot be embedded in shared data; use
`@SpirvType` or the `std.spirv` image helpers to declare the concrete resource
in shader code.

## Known limitations

- Zig 0.17.1's SPIR-V backend does not expose location or descriptor-binding
  decorations. The host metadata describes locations; consumers that require
  explicit decorations can post-process the module with the `spirv` tools.
- One vertex storage buffer and one uniform block name are used per module
  (`vfshader_vertices`, `vfshader_uniforms`). Use a single `Vertex(T)` and a
  single `Uniform(U)` instantiation per shader module.
- A module may use one inter-stage interface per direction, with at most 64
  leaves.
- External payloads use the Zig `extern struct` layout. This is not std140;
  use layout-compatible fields when targeting APIs that require std140.
