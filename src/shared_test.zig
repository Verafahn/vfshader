const std = @import("std");
const vfshader = @import("root.zig");
const view_mod = @import("view.zig");

const Vec2 = [2]f32;
const Vec3 = [3]f32;
const Vec4 = [4]f32;

const VertexData = extern struct {
    pos: Vec4,
    normal: Vec3,
    uv: Vec2,
};

test "vertex host staging and attributes" {
    const Vertex = vfshader.Vertex(VertexData);
    const vertices = [_]VertexData{
        .{ .pos = .{ 1, 2, 3, 1 }, .normal = .{ 0, 1, 0 }, .uv = .{ 0, 0 } },
        .{ .pos = .{ 4, 5, 6, 1 }, .normal = .{ 0, 0, 1 }, .uv = .{ 1, 1 } },
    };
    Vertex.store(&vertices);
    defer Vertex.clear();

    try std.testing.expectEqual(@as(usize, 2), Vertex.count());
    try std.testing.expectEqual(@as(u32, @sizeOf(VertexData)), Vertex.stride());
    try std.testing.expectEqual(@as(usize, 2 * @sizeOf(VertexData)), Vertex.bytes().len);

    const attributes = Vertex.attributes();
    try std.testing.expectEqual(@as(usize, 3), attributes.len);
    try std.testing.expectEqualStrings("pos", attributes[0].name);
    try std.testing.expectEqual(@as(u32, 0), attributes[0].location);
    try std.testing.expectEqual(@as(u32, 4), attributes[0].format.components);
    try std.testing.expectEqualStrings("normal", attributes[1].name);
    try std.testing.expectEqual(@as(u32, 1), attributes[1].location);
    try std.testing.expectEqual(@as(u32, 2), attributes[2].location);
    try std.testing.expectEqual(@as(u32, @offsetOf(VertexData, "normal")), attributes[1].offset);
}

test "uniform host staging uses the external layout" {
    const UniformData = extern struct {
        mvp: [4][4]f32,
        tint: [4]f32,
    };
    const Uniform = vfshader.Uniform(UniformData);
    const columns = [4][4]f32{
        .{ 1, 0, 0, 0 },
        .{ 0, 1, 0, 0 },
        .{ 0, 0, 1, 0 },
        .{ 0, 0, 0, 1 },
    };
    Uniform.store(.{ .mvp = columns, .tint = .{ 1, 0.5, 0.25, 1 } });
    defer Uniform.clear();

    try std.testing.expect(Uniform.isStaged());
    try std.testing.expectEqual(@as(u32, @sizeOf(UniformData)), Uniform.size());
    try std.testing.expectEqual(@as(usize, @sizeOf(UniformData)), Uniform.bytes().len);

    const tint_offset = @offsetOf(UniformData, "tint");
    const stored_tint = std.mem.readInt(u32, Uniform.bytes()[tint_offset..][0..4], .little);
    try std.testing.expectEqual(@as(u32, @bitCast(@as(f32, 1))), stored_tint);
}

test "pipeline layout metadata" {
    const Data = struct {
        normal: @Vector(4, f32),
        color: @Vector(3, f32),
        tex_coor: @Vector(2, f32),
    };
    const Out = vfshader.Pipeline(Data, .out);
    const In = vfshader.Pipeline(Data, .in);

    try std.testing.expectEqual(@as(u32, 3), Out.locationCount());
    try std.testing.expectEqual(@as(u32, 3), In.locationCount());
    try std.testing.expectEqualStrings("tex_coor", Out.attributes()[2].name);
    try std.testing.expectEqual(@as(u32, 2), Out.attributes()[2].location);
}

test "pipeline exposes pointers to raw vector fields" {
    const Data = struct {
        position: @Vector(4, f32),
    };
    const Out = vfshader.Pipeline(Data, .out);
    const Pointer = @FieldType(Out.LoadType(), "position");
    try std.testing.expect(Pointer == *@Vector(4, f32));
    try std.testing.expectEqual(@as(u32, 1), Out.locationCount());
}

test "shader view wraps raw vectors and column matrices" {
    const Raw = extern struct {
        position: [4]f32,
        columns: [4][4]f32,
    };
    const Viewed = vfshader.View(Raw);
    try std.testing.expect(@FieldType(Viewed, "position") == vfshader.Vector(f32, 4));
    try std.testing.expect(@FieldType(Viewed, "columns") == vfshader.Matrix(f32, 4, 4));

    const raw: Raw = .{
        .position = .{ 1, 2, 3, 4 },
        .columns = .{
            .{ 1, 0, 0, 0 },
            .{ 0, 1, 0, 0 },
            .{ 0, 0, 1, 0 },
            .{ 0, 0, 0, 1 },
        },
    };
    const viewed = view_mod.makeView(Raw, raw);
    try std.testing.expectEqual(raw.position[0], viewed.position.data[0]);
    try std.testing.expectEqual(raw.position[3], viewed.position.data[3]);
    try std.testing.expect(viewed.columns.eql(vfshader.Matrix(f32, 4, 4).identity()));
}
