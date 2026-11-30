//! Target queries shared by host-side and shader-side code.

const builtin = @import("builtin");

/// Returns whether the current compilation targets SPIR-V.
pub inline fn isSpirv() bool {
    return builtin.target.cpu.arch.isSpirv();
}
