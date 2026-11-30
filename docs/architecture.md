# Architecture

## Modules

The build exports two modules:

- `spirv` (`src/spirv/root.zig`) — symbolic SPIR-V and the binary tools.
- `vfshader` (`src/root.zig`) — shared host/shader data helpers and math.

`vfshader` depends on `spirv` through relative imports; `spirv` does not depend
on `vfshader`.

## Source layout

| Path | Responsibility |
| --- | --- |
| `src/root.zig` | Public `vfshader` surface |
| `src/reflect.zig` | Compile-time validation, layout, attributes, serialization |
| `src/view.zig` | Shader-side views of raw external data |
| `src/vertex.zig` | `Vertex(T)` host staging and shader loading |
| `src/uniform.zig` | `Uniform(T)` host staging and shader loading |
| `src/pipeline.zig` | `Pipeline(Data, direction)` interface loading and metadata |
| `src/sampler.zig` | Opaque sampler/image markers |
| `src/math/matrix.zig` | `Matrix(T, M, N)` and `Vector(T, N)` |
| `src/type_util.zig` | Comptime struct/tuple rebuilding |
| `src/interface_names.zig` | Literal SPIR-V interface variable names |
| `src/spirv/root.zig` | Public `spirv` surface |
| `src/spirv/assemble.zig` | Symbolic instructions to words/bytes |
| `src/spirv/decode.zig` | Words/bytes to symbolic instructions |
| `src/spirv/validate.zig` | Structural and identifier validation |
| `src/spirv/text.zig` | SPIR-V assembly formatting |
| `src/spirv/asm.zig` | SPIR-V inline assembly wrappers |
| `src/spirv/binary.zig` | Header and endianness helpers |
| `src/spirv/generated/` | Generated grammar declarations |

## Host and shader dispatch

All shared helpers are compiled for both targets. Host-only and shader-only
functions use `comptime` target checks:

```zig
if (comptime !vfshader.isSpirv()) @compileError("shader only");
if (comptime vfshader.isSpirv()) @compileError("host only");
```

Staging buffers have zero length on SPIR-V targets; shader-only declarations
use `@SpirvType` and are not analyzed on the host.

## Build functions

`build.zig` separates responsibilities:

- `addSpirvModule` — create the `spirv` module.
- `addVfshaderModule` — create the `vfshader` module.
- `addModuleTests` — attach a test artifact to a module.
- `addGenerator` — run the grammar generator.
- `addShaderCheck` — compile a shader for `spirv32-vulkan` with the stage2
  SPIR-V backend.
- `addSpirvDis` — install the `spirv-dis` command-line tool.
- `addExhaustiveConstructorTests` — compile-check every generated constructor.

`zig build test` runs the unit tests and the shader compile check. Test modules
are compiled with `ReleaseSafe` to keep compiler memory bounded while retaining
safety checks. `zig build test-exhaustive` runs the exhaustive constructor
checks, and `zig build generate` regenerates `src/spirv/generated/`.
