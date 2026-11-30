//! Compile-only shader used to verify the SPIR-V code paths.

const std = @import("std");
const s = @import("root.zig");
const spirv_asm = @import("spirv/asm.zig");

const VertexType = extern struct {
    pos: [4]f32,
    normal: [3]f32,
};

const UniformType = extern struct {
    mvp: [4][4]f32,
    tint: [4]f32,
};

const StageData = struct {
    normal: @Vector(4, f32),
    color: @Vector(3, f32),
    tex_coor: @Vector(2, f32),
};

const Vertex = s.Vertex(VertexType);
const Uniforms = s.Uniform(UniformType);
const PipelineOut = s.Pipeline(StageData, .out);
const PipelineIn = s.Pipeline(StageData, .in);

export fn vertexMain() callconv(.spirv_vertex) void {
    const vertex = Vertex.load();
    const uniforms = Uniforms.load();
    const position = uniforms.mvp.mul(vertex.pos.data) + uniforms.tint.data;
    std.spirv.position_out.* = position;

    const out = PipelineOut.load();
    out.normal.* = .{ vertex.normal.data[0], vertex.normal.data[1], vertex.normal.data[2], 1 };
    out.color.* = .{ 1, 0, 0 };
    out.tex_coor.* = .{ 0, 0 };
}

export fn fragmentMain() callconv(.{ .spirv_fragment = .{} }) void {
    const data = PipelineIn.load();
    const derivative = spirv_asm.dpdx(std.spirv.frag_coord);
    std.spirv.position_out.* = data.normal + derivative * @as(@Vector(4, f32), @splat(0));
}
