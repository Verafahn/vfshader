# vfshader

`vfshader` is a Zig library for writing vertex and fragment shaders from shared
host and shader data types, plus a complete symbolic SPIR-V toolkit.

- **Shared data** — describe vertex inputs, uniforms, and inter-stage data once;
  dispatch the same declarations to host and shader code.
- **Shader math** — column-major matrices and vectors built on `@Vector`, with
  SPIR-V inline assembly fast paths.
- **SPIR-V tools** — encode, decode, format, and validate SPIR-V modules using a
  symbolic `union(enum)` representation generated from the official Khronos
  grammar.

Requires **Zig 0.17.1**.

> Zig 0.17.1 rejects `@Vector` fields inside `extern struct`s. External vertex
> and uniform types therefore store vectors as `[N]f32` and matrices as
> `[N][M]f32`; the shader-side `load` functions wrap them in `Vector` and
> `Matrix` views. See [Shared types](docs/shared-types.md).

## Modules

| Module | Purpose |
| --- | --- |
| `vfshader` | Vertex, uniform, pipeline, and math helpers |
| `spirv` | Symbolic SPIR-V instructions, assembler, disassembler, validator |

The modules are exported by `build.zig` as `vfshader` and `spirv`.

## Quick start

Add the dependency to your build and import the module:

```zig
const vfshader = @import("vfshader");
```

### Vertex input

```zig
// shared_types.zig
pub const vertex_type = extern struct {
    position: [4]f32,
    color: [4]f32,
};
```

```zig
// host
const vfshader = @import("vfshader");
const Vertex = vfshader.Vertex(@import("shared_types").vertex_type);

const vertices = [_]@import("shared_types").vertex_type{
    .{ .position = .{ 0, 0, 0, 1 }, .color = .{ 1, 0, 0, 1 } },
};
Vertex.store(&vertices);
// pass Vertex.bytes() and Vertex.attributes() to your graphics API
upload(Vertex.bytes(), Vertex.attributes());
```

```zig
// shader
const std = @import("std");
const vfshader = @import("vfshader");
const Vertex = vfshader.Vertex(@import("shared_types").vertex_type);

export fn main() callconv(.spirv_vertex) void {
    const vertex = Vertex.load();
    std.spirv.position_out.* = vertex.position.data;
}
```

### Uniforms

```zig
pub const uniform_type = extern struct {
    mvp: [4][4]f32,
};

const Uniforms = vfshader.Uniform(uniform_type);
```

On the host call `Uniforms.store(value)`. In a shader call `Uniforms.load()`;
the `mvp` field is view-wrapped as `Matrix(f32, 4, 4)` and can be multiplied
with `vertex.position.data`.

### Inter-stage data

```zig
const StageData = struct {
    normal: @Vector(4, f32),
    color: @Vector(3, f32),
    tex_coor: @Vector(2, f32),
};

const PipelineOut = vfshader.Pipeline(StageData, .out);
const PipelineIn = vfshader.Pipeline(StageData, .in);
```

The output view returns pointers (`out.normal.* = ...`), while the input view
returns values.

### Math

```zig
const Mat4 = vfshader.Matrix(f32, 4, 4);
const Vec4 = vfshader.Vector(f32, 4);

const identity = Mat4.identity();
const v = Vec4{ .data = .{ 1, 2, 3, 1 } };
const result = identity.mul(v); // Vec4
```

Matrices are column-major and are stored as one flat `@Vector(M * N, T)`.
Vectors are matrices with one column; there is no separate vector type.

### SPIR-V

```zig
const spirv = @import("spirv");

const code = [_]spirv.Instruction{
    .OpCapability(.Shader),
    .OpMemoryModel(.Logical, .GLSL450),
    .OpEntryPoint(.GLCompute, .main, "main"),
    .OpExecutionMode(.main, spirv.operand_kinds.ExecutionMode.localSize(1, 1, 1)),
    .OpTypeVoid(.void),
    .OpTypeFunction(.@"fn", .void),
    .OpFunction(.main, .void, .None, .@"fn"),
    .OpLabel(.entry),
    .OpReturn,
    .OpFunctionEnd,
};

const words = try spirv.assemble(allocator, &code, .{});
var module = try spirv.decode(allocator, words, .{});
defer module.deinit();
try spirv.validate(allocator, module.instructions);

const assembly = try spirv.format(allocator, module.instructions);
```

## Documentation

- [Architecture](docs/architecture.md)
- [Shared types and layouts](docs/shared-types.md)
- [Matrix and vector math](docs/math.md)
- [SPIR-V tools](docs/spirv.md)
- [Code generation](docs/code-generation.md)
- [API conventions](docs/api-conventions.md)

## Building and testing

```sh
zig build test
zig build test-exhaustive
```

The test step also compile-checks a complete shader for `spirv32-vulkan`.
`test-exhaustive` compiles every generated constructor and is intentionally
kept out of the default suite because it is resource-intensive.

Regenerate the SPIR-V declarations after updating the JSON grammar:

```sh
zig build generate
```

Install the disassembler:

```sh
zig build
./zig-out/bin/spirv-dis module.spv
```
