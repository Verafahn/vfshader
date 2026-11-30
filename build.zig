const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const spirv = b.addModule("spirv", .{
        .root_source_file = b.path("src/spirv/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const vfshader = b.addModule("vfshader", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const test_spirv = b.addTest(.{ .root_module = spirv });
    const test_vfshader = b.addTest(.{ .root_module = vfshader });

    // TODO: Test Steps.
}
