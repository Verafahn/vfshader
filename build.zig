const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    _ = addSpirvModule(b, target, optimize);
    _ = addVfshaderModule(b, target, optimize);

    const test_step = b.step("test", "Run all unit tests and compile-check shaders");
    test_step.dependOn(addModuleTests(b, target, "src/spirv/root.zig"));
    test_step.dependOn(addModuleTests(b, target, "src/root.zig"));
    test_step.dependOn(addShaderCheck(b));

    b.step("generate", "Regenerate the SPIR-V declarations from the JSON grammar")
        .dependOn(addGenerator(b));

    b.step("test-exhaustive", "Compile-check every generated SPIR-V constructor")
        .dependOn(addExhaustiveConstructorTests(b));

    b.installArtifact(addSpirvDis(b));
}

fn addSpirvModule(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) *std.Build.Module {
    return b.addModule("spirv", .{
        .root_source_file = b.path("src/spirv/root.zig"),
        .target = target,
        .optimize = optimize,
    });
}

fn addVfshaderModule(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) *std.Build.Module {
    return b.addModule("vfshader", .{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });
}

fn addModuleTests(b: *std.Build, target: std.Build.ResolvedTarget, root_source_file: []const u8) *std.Build.Step {
    const tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path(root_source_file),
            .target = target,
            // ReleaseSafe keeps safety checks while using far less compiler
            // memory than Debug for the generated SPIR-V declarations.
            .optimize = .ReleaseSafe,
        }),
    });
    const run = b.addRunArtifact(tests);
    return &run.step;
}

fn addGenerator(b: *std.Build) *std.Build.Step {
    const generator = b.addExecutable(.{
        .name = "generate-spirv",
        .root_module = b.createModule(.{
            .root_source_file = b.path("tools/generate.zig"),
            .target = b.graph.host,
            .optimize = .Debug,
        }),
    });
    const run = b.addRunArtifact(generator);
    run.setCwd(b.path("."));
    run.has_side_effects = true;

    const format = b.addSystemCommand(&.{ b.graph.zig_exe, "fmt", "." });
    format.setCwd(b.path("src/spirv/generated"));
    format.has_side_effects = true;
    format.step.dependOn(&run.step);
    return &format.step;
}

fn addSpirvDis(b: *std.Build) *std.Build.Step.Compile {
    const tool_spirv = b.createModule(.{
        .root_source_file = b.path("src/spirv/root.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    });
    const module = b.createModule(.{
        .root_source_file = b.path("tools/spirv_dis.zig"),
        .target = b.graph.host,
        .optimize = .ReleaseSafe,
    });
    module.addImport("spirv", tool_spirv);
    return b.addExecutable(.{ .name = "spirv-dis", .root_module = module });
}

fn addExhaustiveConstructorTests(b: *std.Build) *std.Build.Step {
    const tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/spirv/constructor_test.zig"),
            .target = b.graph.host,
            .optimize = .Debug,
        }),
    });
    const run = b.addRunArtifact(tests);
    return &run.step;
}

fn addShaderCheck(b: *std.Build) *std.Build.Step {
    const spirv_target = b.resolveTargetQuery(.{
        .cpu_arch = .spirv32,
        .os_tag = .vulkan,
    });
    const module = b.createModule(.{
        .root_source_file = b.path("src/shader_test.zig"),
        .target = spirv_target,
        .optimize = .ReleaseSmall,
    });
    const shader = b.addObject(.{
        .name = "shader-check",
        .root_module = module,
        .use_llvm = false,
    });
    return &shader.step;
}
