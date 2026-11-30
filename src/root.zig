//! Host-side and shader-side utilities for building vertex and fragment
//! shaders from shared data types.
//!
//! See `docs/` for detailed documentation of every module.

const math_matrix = @import("math/matrix.zig");
const vertex_mod = @import("vertex.zig");
const uniform_mod = @import("uniform.zig");
const pipeline_mod = @import("pipeline.zig");
const sampler_mod = @import("sampler.zig");
const reflect_mod = @import("reflect.zig");
const view_mod = @import("view.zig");
const target_mod = @import("spirv/target.zig");

/// Returns a column-major matrix type.
pub const Matrix = math_matrix.Matrix;

/// Returns a vector type, i.e. a matrix with one column.
pub const Vector = math_matrix.Vector;

/// Returns the vertex input helpers for an external vertex type.
pub const Vertex = vertex_mod.Vertex;

/// Returns the uniform helpers for an external uniform type.
pub const Uniform = uniform_mod.Uniform;

/// Returns the inter-stage interface helpers for a data type.
pub const Pipeline = pipeline_mod.Pipeline;

/// The direction of a pipeline interface.
pub const Direction = pipeline_mod.Direction;

/// An opaque sampler marker.
pub const Sampler = sampler_mod.Sampler;

/// An opaque image marker.
pub const Image = sampler_mod.Image;

/// An opaque sampled-image marker.
pub const SampledImage = sampler_mod.SampledImage;

/// Returns the shader view type for a raw external type.
pub const View = view_mod.View;

/// Compile-time reflection helpers for shared data.
pub const reflect = reflect_mod;

/// Returns whether the current compilation targets SPIR-V.
pub const isSpirv = target_mod.isSpirv;

test {
    _ = @import("math/matrix_test.zig");
    _ = @import("shared_test.zig");
}
