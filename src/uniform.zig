//! Uniform data shared by host and shader code.

const std = @import("std");
const reflect = @import("reflect.zig");
const spirv_target = @import("spirv/target.zig");
const view_mod = @import("view.zig");

/// Returns the uniform helpers for `T`.
///
/// # Arguments
/// - `T`: An `extern struct` describing the uniform block.
///
/// # Return
/// A namespace with a host-side staging function and a shader-side `load`
/// function.
///
/// # Note
/// Host-side staging is not thread-safe. The uniform block layout is the Zig
/// `extern struct` layout on both sides.
pub fn Uniform(comptime T: type) type {
    reflect.validateExternal(T);
    const block_size = @sizeOf(T);
    if (block_size == 0) @compileError("Uniform type must not be zero-sized");

    return struct {
        const staging_size = if (spirv_target.isSpirv()) 0 else block_size;
        var staging: [staging_size]u8 align(64) = undefined;
        var staged = false;

        /// The uniform block type.
        pub const value_type = T;

        /// Serializes `value` into the host staging buffer.
        ///
        /// # Arguments
        /// - `value`: The uniform value to stage.
        ///
        /// # Note
        /// This function is only available on the host. Use [`bytes`] to
        /// retrieve the staged data for uploading.
        pub fn store(value: T) void {
            if (comptime spirv_target.isSpirv()) @compileError("Uniform.store is only available on the host");
            @memset(staging[0..], 0);
            reflect.writeValue(T, value, staging[0..]);
            staged = true;
        }

        /// Loads the uniform block in a shader.
        ///
        /// # Return
        /// The uniform value for the current invocation, with raw vectors and
        /// column matrices wrapped in the math types described by
        /// [`View`](view.zig).
        ///
        /// # Note
        /// This function is only available in SPIR-V shaders. The host must
        /// upload [`bytes`] to the uniform buffer.
        pub fn load() view_mod.View(T) {
            if (comptime !spirv_target.isSpirv()) @compileError("Uniform.load is only available in SPIR-V shaders");
            const pointer = @extern(*addrspace(.uniform) T, .{ .name = "vfshader_uniforms" });
            return view_mod.makeView(T, pointer.*);
        }

        /// Returns the staged uniform bytes.
        ///
        /// # Note
        /// This function is only available on the host.
        pub fn bytes() []const u8 {
            if (comptime spirv_target.isSpirv()) @compileError("Uniform.bytes is only available on the host");
            return staging[0..];
        }

        /// Returns whether a value has been staged.
        pub inline fn isStaged() bool {
            return staged;
        }

        /// Returns the byte size of the uniform block.
        pub inline fn size() u32 {
            return @intCast(block_size);
        }

        /// Returns the alignment of the uniform block.
        pub inline fn alignment() u32 {
            return @intCast(@alignOf(T));
        }

        /// Returns the uniform field descriptions.
        pub inline fn attributes() []const reflect.Attribute {
            return reflect.attributes(T, true);
        }

        /// Clears the host staging buffer.
        ///
        /// # Note
        /// This function is only available on the host.
        pub fn clear() void {
            if (comptime spirv_target.isSpirv()) @compileError("Uniform.clear is only available on the host");
            staged = false;
        }
    };
}
