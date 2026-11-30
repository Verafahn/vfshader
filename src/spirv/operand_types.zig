//! Concrete operand payload types shared by generated SPIR-V declarations.

const id_mod = @import("id.zig");
const number_mod = @import("number.zig");

/// A SPIR-V identifier.
pub const Id = id_mod.Id;

/// A context-dependent numeric literal.
pub const Number = number_mod.Number;

/// A literal integer followed by an identifier.
pub const PairLiteralIntegerIdRef = struct {
    /// The literal integer.
    literal: u32,
    /// The referenced identifier.
    id: Id,
};

/// An identifier followed by a literal integer.
pub const PairIdRefLiteralInteger = struct {
    /// The referenced identifier.
    id: Id,
    /// The literal integer.
    literal: u32,
};

/// Two identifiers.
pub const PairIdRefIdRef = struct {
    /// The first identifier.
    first: Id,
    /// The second identifier.
    second: Id,
};

/// How an identifier in the symbolic SPIR-V representation is represented.
pub const IdMode = enum {
    /// Result identifiers are named after their defining instruction.
    symbolic,
    /// Every identifier keeps its numeric value.
    numeric,
};

/// A single parameter of a parameterized bit-enum flag.
pub const BitParam = union(enum) {
    /// An identifier operand.
    id: Id,
    /// An integer or enumerant operand.
    literal: u32,
    /// A floating-point operand.
    float: f32,
    /// A string operand.
    string: []const u8,
};
