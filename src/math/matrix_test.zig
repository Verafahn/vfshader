const std = @import("std");
const matrix_mod = @import("matrix.zig");

const Matrix = matrix_mod.Matrix;
const Vector = matrix_mod.Vector;

test "matrix multiplication is column-major" {
    const Mat2 = Matrix(f32, 2, 2);
    const a: Mat2 = .{ .data = .{ 1, 3, 2, 4 } };
    const b: Mat2 = .{ .data = .{ 5, 7, 6, 8 } };
    const c = a.mul(b);

    try std.testing.expectEqual(@as(f32, 19), c.at(0, 0));
    try std.testing.expectEqual(@as(f32, 43), c.at(1, 0));
    try std.testing.expectEqual(@as(f32, 22), c.at(0, 1));
    try std.testing.expectEqual(@as(f32, 50), c.at(1, 1));
}

test "matrix times raw vector" {
    const Mat2 = Matrix(f32, 2, 2);
    const a: Mat2 = .{ .data = .{ 1, 3, 2, 4 } };
    const v: @Vector(2, f32) = .{ 5, 6 };
    const result = a.mul(v);
    try std.testing.expectEqual(@as(f32, 17), result[0]);
    try std.testing.expectEqual(@as(f32, 39), result[1]);
}

test "identity, transpose, determinant, and inverse" {
    const Mat3 = Matrix(f32, 3, 3);
    const id = Mat3.identity();
    const a: Mat3 = .{ .data = .{
        2, 0, 0,
        0, 4, 0,
        0, 0, 8,
    } };
    try std.testing.expect(a.mul(id).eql(a));
    try std.testing.expect(a.transpose().eql(a));
    try std.testing.expectEqual(@as(f32, 64), a.determinant());

    const inverse = a.inverse().?;
    try std.testing.expect(inverse.mul(a).eql(id));
}

test "four by four determinant and inverse" {
    const Mat4 = Matrix(f32, 4, 4);
    const a: Mat4 = .{ .data = .{
        2, 0, 0, 0,
        0, 4, 0, 0,
        0, 0, 8, 0,
        0, 0, 0, 16,
    } };
    try std.testing.expectEqual(@as(f32, 1024), a.determinant());
    const inverse = a.inverse().?;
    try std.testing.expect(inverse.mul(a).eql(Mat4.identity()));
}

test "vector operations" {
    const Vec3 = Vector(f32, 3);
    const a: Vec3 = .{ .data = .{ 1, 2, 3 } };
    const b: Vec3 = .{ .data = .{ 4, 5, 6 } };
    try std.testing.expectEqual(@as(f32, 32), a.dot(b));
    try std.testing.expectEqual(@as(f32, 5), a.add(b).at(0, 0));
    try std.testing.expectEqual(@as(f32, 6), a.scale(2).at(2, 0));
    try std.testing.expectEqual(@as(f32, -3), a.cross(b).at(0, 0));
    try std.testing.expectEqual(@as(f32, 6), a.cross(b).at(1, 0));
    try std.testing.expectEqual(@as(f32, -3), a.cross(b).at(2, 0));
}
