//! Minimal SPIR-V disassembler command-line tool.
//!
//! Usage: spirv-dis <module.spv>

const std = @import("std");
const spirv = @import("spirv");

pub fn main(init: std.process.Init.Minimal) !void {
    var arena_state = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena_state.deinit();
    const gpa = arena_state.allocator();

    var argument_iterator = try std.process.Args.Iterator.initAllocator(init.args, gpa);
    defer argument_iterator.deinit();
    _ = argument_iterator.next();
    const path = argument_iterator.next() orelse {
        std.debug.print("usage: spirv-dis <module.spv>\n", .{});
        return error.MissingArgument;
    };

    var threaded: std.Io.Threaded = .init(gpa, .{});
    defer threaded.deinit();
    const io = threaded.io();

    const bytes = try std.Io.Dir.cwd().readFileAlloc(io, path, gpa, .limited(256 * 1024 * 1024));
    var module = try spirv.decodeBytes(gpa, bytes, .{});
    defer module.deinit();
    try spirv.validate(gpa, module.instructions);

    const text = try spirv.format(gpa, module.instructions);
    try std.Io.File.stdout().writeStreamingAll(io, text);
}
