//! Vertex input storage shared by host and shader code.

const std = @import("std");
const reflect = @import("reflect.zig");
const spirv_target = @import("spirv/target.zig");
const view_mod = @import("view.zig");

/// The maximum number of bytes a host-side staging buffer can hold.
pub const max_staging_bytes: usize = 1 << 20;

/// Returns the vertex input helpers for `T`.
///
/// # Arguments
/// - `T`: An `extern struct` describing one vertex.
///
/// # Return
/// A namespace with host-side staging functions and a shader-side `load`
/// function.
///
/// # Note
/// Host-side staging is not thread-safe. The shader reads the staged records
/// from a storage buffer indexed by `gl_VertexIndex`.
pub fn Vertex(comptime T: type) type {
    reflect.validateExternal(T);
    const record_size = @sizeOf(T);
    if (record_size == 0) @compileError("Vertex type must not be zero-sized");

    return struct {
        const staging_size = if (spirv_target.isSpirv()) 0 else max_staging_bytes;
        var staging: [staging_size]u8 align(64) = undefined;
        var staged_length: usize = 0;
        var staged_count: usize = 0;

        /// The vertex record type.
        pub const value_type = T;

        /// Copies `vertices` into the host staging buffer.
        ///
        /// # Arguments
        /// - `vertices`: The vertex records to stage.
        ///
        /// # Note
        /// This function is only available on the host. Use [`bytes`] to
        /// retrieve the staged data for uploading.
        ///
        /// # Panic
        /// The staged data exceeds [`max_staging_bytes`].
        pub fn store(vertices: []const T) void {
            if (comptime spirv_target.isSpirv()) @compileError("Vertex.store is only available on the host");
            const total = vertices.len * record_size;
            if (total > max_staging_bytes) @panic("Vertex staging buffer is too small");
            @memset(staging[0..total], 0);
            for (vertices, 0..) |vertex, index| {
                reflect.writeValue(T, vertex, staging[index * record_size ..][0..record_size]);
            }
            staged_length = total;
            staged_count = vertices.len;
        }

        /// Loads the vertex for the current invocation.
        ///
        /// # Return
        /// The vertex record for `gl_VertexIndex`, with raw vectors wrapped in
        /// the math types described by [`View`](view.zig).
        ///
        /// # Note
        /// This function is only available in SPIR-V shaders. The records are
        /// read from a storage buffer; the host must upload [`bytes`] to that
        /// buffer.
        pub fn load() view_mod.View(T) {
            if (comptime !spirv_target.isSpirv()) @compileError("Vertex.load is only available in SPIR-V shaders");
            const Storage = extern struct {
                data: @SpirvType(.{ .runtime_array = T }),
            };
            const buffer = @extern(*addrspace(.storage_buffer) Storage, .{ .name = "vfshader_vertices" });
            return view_mod.makeView(T, buffer.data[std.spirv.vertex_index]);
        }

        /// Returns the staged bytes.
        ///
        /// # Note
        /// This function is only available on the host.
        pub fn bytes() []const u8 {
            if (comptime spirv_target.isSpirv()) @compileError("Vertex.bytes is only available on the host");
            return staging[0..staged_length];
        }

        /// Returns the number of staged vertices.
        pub inline fn count() usize {
            return staged_count;
        }

        /// Returns the byte size of one vertex record.
        pub inline fn stride() u32 {
            return @intCast(record_size);
        }

        /// Returns the vertex attribute descriptions.
        pub inline fn attributes() []const reflect.Attribute {
            return reflect.attributes(T, true);
        }

        /// Clears the host staging buffer.
        ///
        /// # Note
        /// This function is only available on the host.
        pub fn clear() void {
            if (comptime spirv_target.isSpirv()) @compileError("Vertex.clear is only available on the host");
            staged_length = 0;
            staged_count = 0;
        }
    };
}
