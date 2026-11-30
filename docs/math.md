# Matrix and vector math

`Matrix(T, M, N)` returns a column-major matrix type. `Vector(T, N)` is an
alias for `Matrix(T, N, 1)`; vectors have no independent type.

## Storage

- `data: @Vector(M * N, T)`.
- Element `(row, column)` is at `row + column * M`.
- `[N]@Vector(M, T)` column arrays convert to and from `data` with `@bitCast`.

## Constructors

```zig
const Mat4 = @import("vfshader").Matrix(f32, 4, 4);
const Vec4 = @import("vfshader").Vector(f32, 4);

const zero = Mat4.zero();
const all_ones = Mat4.splat(1);
const identity = Mat4.identity();       // square only
const from_columns = Mat4.fromColumns(.{ ... });
const from_data = Mat4.fromData(@Vector(16, f32){ ... });
```

`identity`, `dot`, `length`, `normalize`, `cross`, `determinant`, and `inverse`
have compile-time dimension or scalar-type requirements documented on each
method.

## Multiplication

`mul` is the only operation that accepts `anytype`:

```zig
const a = Mat4.identity();
const b = Mat4.identity();
const vector = Vec4{ .data = .{ 1, 2, 3, 1 } };

const matrix_result = a.mul(b);          // Mat4
const vector_result = a.mul(vector);     // Vec4
const raw_result = a.mul(@Vector(4, f32){ 1, 2, 3, 1 }); // @Vector(4, f32)
const scaled = a.mul(2.0);               // Mat4
```

The right-hand side may be a scalar, a matrix from this library, one of its
vectors, or a raw `@Vector(N, T)` column vector.

## Accuracy and formatting

- `inverse` uses Gauss-Jordan elimination and returns `null` for singular
  matrices.
- `determinant` uses cofactor expansion and supports square matrices up to
  4 by 4.
- `inverse` requires a floating-point scalar type.

## SPIR-V fast paths

When compiling for SPIR-V, `add`, `sub`, `scale`, and vector dot products use
inline assembly wrappers from `src/spirv/asm.zig` for floating-point vectors
with at most four components. Otherwise the implementation falls back to
`@Vector` operators or explicit loops.

Matrix multiplication uses dot products for each output element, so it benefits
from the same assembly path without requiring SPIR-V matrix types in inline
assembly (Zig rejects array operands in inline assembly).
