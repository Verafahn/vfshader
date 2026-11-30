//! Opaque markers for shader-only resource types.
//!
//! These types identify bindings that only exist on the shader side. They
//! cannot be embedded in shared vertex or uniform data. Inside a shader, use
//! `@SpirvType` (or `std.spirv` image helpers) to declare the concrete
//! resource; these markers are intended for shared type descriptions and
//! host-side code generation.

/// An opaque sampler.
pub const Sampler = opaque {};

/// An opaque image.
pub const Image = opaque {};

/// An opaque image combined with a sampler.
pub const SampledImage = opaque {};
