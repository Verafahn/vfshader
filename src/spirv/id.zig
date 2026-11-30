//! Result and reference identifiers used by the symbolic SPIR-V representation.

const std = @import("std");

/// A SPIR-V identifier.
///
/// Identifiers are either symbolic names originating from Zig enum literals,
/// or explicit numeric values originating from a disassembled module.
pub const Id = union(enum) {
    /// A human-readable symbolic name.
    name: []const u8,
    /// An explicit numeric identifier.
    num: u32,

    /// Returns whether two identifiers refer to the same identifier.
    pub inline fn eql(self: Id, other: Id) bool {
        return switch (self) {
            .name => |a| switch (other) {
                .name => |b| std.mem.eql(u8, a, b),
                .num => false,
            },
            .num => |a| switch (other) {
                .name => false,
                .num => |b| a == b,
            },
        };
    }

    /// Formats the identifier using SPIR-V assembly syntax.
    pub fn format(self: Id, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        switch (self) {
            .name => |name| try writer.print("%{s}", .{name}),
            .num => |num| try writer.print("%{d}", .{num}),
        }
    }
};
