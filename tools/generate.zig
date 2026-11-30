//! Generates the symbolic SPIR-V declarations from the Khronos SPIR-V JSON
//! grammar.
//!
//! Run from the repository root:
//!
//!   zig run tools/generate.zig
//!
//! Input:  data/spirv.core.grammar.json
//! Output: src/spirv/generated/operand_kinds.zig
//!         src/spirv/generated/opcodes.zig
//!         src/spirv/generated/instruction.zig

const std = @import("std");
const Allocator = std.mem.Allocator;

const OperandJson = struct {
    kind: []const u8,
    name: ?[]const u8 = null,
    quantifier: ?[]const u8 = null,
};

const InstructionJson = struct {
    opname: []const u8,
    class: []const u8 = "",
    opcode: u16,
    operands: ?[]const OperandJson = null,
    version: []const u8 = "",
    capabilities: ?[]const []const u8 = null,
    extensions: ?[]const []const u8 = null,
};

const EnumerantJson = struct {
    enumerant: []const u8,
    value: std.json.Value,
    parameters: ?[]const OperandJson = null,
    aliases: ?[]const []const u8 = null,
    capabilities: ?[]const []const u8 = null,
    extensions: ?[]const []const u8 = null,
    version: ?[]const u8 = null,
};

const KindJson = struct {
    category: []const u8,
    kind: []const u8,
    enumerants: ?[]const EnumerantJson = null,
};

const GrammarJson = struct {
    instructions: []const InstructionJson,
    operand_kinds: []const KindJson,
};

const Context = struct {
    gpa: Allocator,
    kinds: std.StringHashMap(*const KindJson),
    instructions: []InstructionJson,
};

pub fn main() !void {
    var arena_state = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena_state.deinit();
    const gpa = arena_state.allocator();

    var threaded: std.Io.Threaded = .init(gpa, .{});
    defer threaded.deinit();
    const io = threaded.io();

    const source = try std.Io.Dir.cwd().readFileAlloc(io, "data/spirv.core.grammar.json", gpa, .limited(16 * 1024 * 1024));
    const parsed = try std.json.parseFromSliceLeaky(GrammarJson, gpa, source, .{
        .ignore_unknown_fields = true,
    });

    const instructions = try gpa.alloc(InstructionJson, parsed.instructions.len);
    @memcpy(instructions, parsed.instructions);
    std.mem.sort(InstructionJson, instructions, {}, struct {
        fn lessThan(_: void, a: InstructionJson, b: InstructionJson) bool {
            return a.opcode < b.opcode;
        }
    }.lessThan);

    var ctx: Context = .{
        .gpa = gpa,
        .kinds = std.StringHashMap(*const KindJson).init(gpa),
        .instructions = instructions,
    };
    for (parsed.operand_kinds) |*kind| {
        try ctx.kinds.put(kind.kind, kind);
    }

    try generateOperandKinds(io, gpa, &ctx, parsed.operand_kinds);
    try generateOpcodes(io, gpa, &ctx);
    try generateInstruction(io, gpa, &ctx);
    try generateConstructorTests(io, gpa, &ctx);
}

fn categoryOf(ctx: *Context, kind_name: []const u8) ![]const u8 {
    const kind = ctx.kinds.get(kind_name) orelse return error.UnknownOperandKind;
    return kind.category;
}

fn enumerantValue(value: std.json.Value) !u32 {
    return switch (value) {
        .string => |text| std.fmt.parseInt(u32, text, 0),
        .integer => |number| std.math.cast(u32, number) orelse error.InvalidGrammar,
        else => error.InvalidGrammar,
    };
}

fn generateOperandKinds(io: std.Io, gpa: Allocator, ctx: *Context, kinds: []const KindJson) !void {
    var out: std.Io.Writer.Allocating = .init(gpa);
    defer out.deinit();
    const w = &out.writer;

    try w.writeAll(
        \\//! Generated from `data/spirv.core.grammar.json`.
        \\//! Do not edit by hand; run `zig build generate` instead.
        \\
        \\const std = @import("std");
        \\const builders = @import("../builders.zig");
        \\const types = @import("../operand_types.zig");
        \\
        \\/// The category of a SPIR-V operand kind.
        \\pub const Category = enum(u3) {
        \\    id,
        \\    literal,
        \\    value_enum,
        \\    bit_enum,
        \\    composite,
        \\};
        \\
        \\/// A SPIR-V operand kind.
        \\pub const Kind = enum(u8) {
        \\
    );

    for (kinds, 0..) |kind, index| {
        try w.print("    {s} = {d},\n", .{ try snakeEscaped(gpa, kind.kind), index });
    }
    try w.writeAll("};\n\n");

    try w.writeAll(
        \\/// Static information about an operand kind.
        \\pub const Info = struct {
        \\    /// The name used by the SPIR-V specification.
        \\    name: []const u8,
        \\    /// The category of the kind.
        \\    category: Category,
        \\};
        \\
        \\/// Information for every operand kind, indexed by [`Kind`].
        \\pub const infos = [_]Info{
        \\
    );
    for (kinds) |kind| {
        try w.print("    .{{ .name = \"{s}\", .category = .{s} }},\n", .{ kind.kind, categoryField(kind.category) });
    }
    try w.writeAll(
        \\};
        \\
        \\/// Returns the category of `kind`.
        \\pub inline fn categoryOf(kind: Kind) Category {
        \\    return infos[@intFromEnum(kind)].category;
        \\}
        \\
        \\/// Returns the specification name of `kind`.
        \\pub inline fn nameOf(kind: Kind) []const u8 {
        \\    return infos[@intFromEnum(kind)].name;
        \\}
        \\
        \\/// Information about a parameter of a parameterized bit-enum flag.
        \\pub const BitParamInfo = struct {
        \\    /// The kind of the parameter.
        \\    kind: BitParamKind,
        \\};
        \\
        \\/// The kind of a parameter of a parameterized bit-enum flag.
        \\pub const BitParamKind = enum {
        \\    id,
        \\    literal_integer,
        \\    literal_float,
        \\    literal_string,
        \\    value_enum,
        \\};
        \\
        \\/// A named flag of a bit-enum operand kind.
        \\pub const BitFlag = struct {
        \\    /// The bit mask of the flag.
        \\    mask: u32,
        \\    /// The specification name of the flag.
        \\    name: []const u8,
        \\    /// Parameters consumed by the flag, in specification order.
        \\    parameters: []const BitParamInfo = &.{},
        \\};
        \\
        \\/// The maximum number of parameters accepted by any bit-enum value.
        \\pub const max_bit_params = 8;
        \\
        \\/// The maximum number of parameters accepted by any parameterized
        \\/// value-enum value.
        \\pub const max_value_params = 4;
        \\
    );

    for (kinds) |kind| {
        if (std.mem.eql(u8, kind.category, "ValueEnum")) {
            if (hasParameterizedEnumerants(kind)) {
                try generateParameterizedValueEnum(w, gpa, ctx, kind);
            } else {
                try generateValueEnum(w, gpa, kind);
            }
        } else if (std.mem.eql(u8, kind.category, "BitEnum")) {
            try generateBitEnum(w, gpa, ctx, kind);
        }
    }

    // A helper returning the flags of a bit-enum kind, used by text formatting
    // and binary decoding.
    try w.writeAll(
        \\
        \\/// Returns the flag descriptions of a bit-enum operand kind.
        \\pub fn flagsOf(comptime kind: Kind) []const BitFlag {
        \\    return switch (kind) {
        \\
    );
    for (kinds) |kind| {
        if (!std.mem.eql(u8, kind.category, "BitEnum")) continue;
        try w.print("        .{s} => &{s}_flags,\n", .{ try snakeEscaped(gpa, kind.kind), try snakeEscaped(gpa, kind.kind) });
    }
    try w.writeAll(
        \\        else => &.{},
        \\    };
        \\}
        \\
        \\/// Returns the flag descriptions of a parameterized value-enum operand
        \\/// kind.
        \\pub fn valueEnumFlagsOf(comptime kind: Kind) []const BitFlag {
        \\    return switch (kind) {
        \\
    );
    for (kinds) |kind| {
        if (!std.mem.eql(u8, kind.category, "ValueEnum")) continue;
        if (!hasParameterizedEnumerants(kind)) continue;
        try w.print("        .{s} => &{s}_flags,\n", .{ try snakeEscaped(gpa, kind.kind), try snakeEscaped(gpa, kind.kind) });
    }
    try w.writeAll(
        \\        else => &.{},
        \\    };
        \\}
        \\
    );

    try writeFile(io, "src/spirv/generated/operand_kinds.zig", out.written());
}

fn generateValueEnum(w: *std.Io.Writer, gpa: Allocator, kind: KindJson) !void {
    const enumerants = kind.enumerants orelse return;
    const type_name = try enumTypeName(gpa, kind.kind);
    try w.writeAll("\n/// The SPIR-V `");
    try w.writeAll(kind.kind);
    try w.writeAll("` enumerant type.\npub const ");
    try w.writeAll(type_name);
    try w.writeAll(" = enum(u32) {\n");
    for (enumerants) |enumerant| {
        const value = try enumerantValue(enumerant.value);
        try w.print("    {s} = {d},\n", .{ try quoteIdent(gpa, enumerant.enumerant), value });
    }
    try w.writeAll(
        \\
        \\    /// All values accepted by this enumeration.
        \\    pub const values = [_]u32{
        \\
    );
    for (enumerants) |enumerant| {
        try w.print("        {d},\n", .{try enumerantValue(enumerant.value)});
    }
    try w.writeAll(
        \\    };
        \\
        \\    /// Returns the enumerant for `value`, or `null` when the value is not
        \\    /// defined by the SPIR-V specification.
        \\    pub fn fromInt(value: u32) ?@This() {
        \\        for (values) |candidate| {
        \\            if (candidate == value) return @enumFromInt(value);
        \\        }
        \\        return null;
        \\    }
        \\
        \\    /// Returns the specification name of `value`, or `null`.
        \\    pub fn nameOf(value: u32) ?[]const u8 {
        \\        const enumerant = fromInt(value) orelse return null;
        \\        return @tagName(enumerant);
        \\    }
        \\};
        \\
    );
}

fn kindHasParameters(ctx: *Context, kind_name: []const u8) !bool {
    const kind = ctx.kinds.get(kind_name) orelse return false;
    return hasParameterizedEnumerants(kind.*);
}

fn hasParameterizedEnumerants(kind: KindJson) bool {
    const enumerants = kind.enumerants orelse return false;
    for (enumerants) |enumerant| {
        const parameters = enumerant.parameters orelse continue;
        if (parameters.len != 0) return true;
    }
    return false;
}

fn generateParameterizedValueEnum(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, kind: KindJson) !void {
    const enumerants = kind.enumerants orelse return;
    const type_name = try enumTypeName(gpa, kind.kind);
    const raw_type_name = try std.fmt.allocPrint(gpa, "{s}Kind", .{type_name});
    const flags_name = try std.fmt.allocPrint(gpa, "{s}_flags", .{try snakeEscaped(gpa, kind.kind)});

    // The raw enumeration.
    try w.writeAll("\n/// The raw SPIR-V `");
    try w.writeAll(kind.kind);
    try w.writeAll("` enumerants.\npub const ");
    try w.writeAll(raw_type_name);
    try w.writeAll(" = enum(u32) {\n");
    for (enumerants) |enumerant| {
        try w.print("    {s} = {d},\n", .{ try quoteIdent(gpa, enumerant.enumerant), try enumerantValue(enumerant.value) });
    }
    try w.writeAll(
        \\
        \\    /// Returns the enumerant for `value`, or `null` when the value is not
        \\    /// defined by the SPIR-V specification.
        \\    pub fn fromInt(value: u32) ?@This() {
        \\        return switch (value) {
        \\
    );
    for (enumerants) |enumerant| {
        try w.print("            {d} => .{s},\n", .{ try enumerantValue(enumerant.value), try quoteIdent(gpa, enumerant.enumerant) });
    }
    try w.writeAll(
        \\            else => null,
        \\        };
        \\    }
        \\
        \\    /// Returns the specification name of `value`, or `null`.
        \\    pub fn nameOf(value: u32) ?[]const u8 {
        \\        const enumerant = fromInt(value) orelse return null;
        \\        return @tagName(enumerant);
        \\    }
        \\};
        \\
    );

    // The semantic wrapper carrying enumerant parameters.
    try w.writeAll("/// A SPIR-V `");
    try w.writeAll(kind.kind);
    try w.writeAll("` operand including the parameters required by its enumerant.\npub const ");
    try w.writeAll(type_name);
    try w.writeAll(" = struct {\n    /// The raw enumerant.\n    value: ");
    try w.writeAll(raw_type_name);
    try w.writeAll(
        \\,
        \\    /// The number of initialized entries in `params`.
        \\    param_count: u8 = 0,
        \\    /// The parameters of the enumerant, in specification order.
        \\    params: [max_value_params]types.BitParam = undefined,
        \\
        \\    /// Builds a value from a raw enumerant and a parameter list.
        \\    pub inline fn fromRaw(value:
    );
    try w.writeAll(" ");
    try w.writeAll(raw_type_name);
    try w.writeAll(
        \\, parameters: []const types.BitParam) @This() {
        \\        var self: @This() = .{ .value = value, .param_count = @intCast(parameters.len) };
        \\        @memcpy(self.params[0..parameters.len], parameters);
        \\        return self;
        \\    }
        \\
        \\    /// Returns the parameters of this value.
        \\    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        \\        return self.params[0..self.param_count];
        \\    }
        \\
        \\    /// Converts an enum literal, enumeration value, or a value of this type
        \\    /// into this type.
        \\    pub inline fn fromAny(value: anytype) @This() {
        \\        const T = @TypeOf(value);
        \\        if (T == @This()) return value;
        \\        return switch (@typeInfo(T)) {
        \\            .enum_literal => fromLiteral(@tagName(value)),
        \\            .@"enum" => .{ .value = @enumFromInt(@intFromEnum(value)) },
        \\            else => @compileError("Expected a
    );
    try w.writeAll(" `");
    try w.writeAll(type_name);
    try w.writeAll(
        \\` value, found '" ++ @typeName(T) ++ "'"),
        \\        };
        \\    }
        \\
        \\    inline fn fromLiteral(comptime name: []const u8) @This() {
        \\
    );
    for (enumerants) |enumerant| {
        const has_parameters = enumerant.parameters != null and enumerant.parameters.?.len > 0;
        try w.print("        if (comptime std.mem.eql(u8, name, \"{s}\")) {{\n", .{enumerant.enumerant});
        if (has_parameters) {
            try w.print("            @compileError(\"{s}.{s} requires parameters; use {s}.{s}(...) instead\");\n", .{
                type_name,
                enumerant.enumerant,
                type_name,
                try lowerCamel(gpa, enumerant.enumerant),
            });
        } else {
            try w.print("            return .{{ .value = .{s} }};\n", .{try quoteIdent(gpa, enumerant.enumerant)});
        }
        try w.writeAll("        }\n");
    }
    try w.print("        @compileError(\"Unknown {s} enumerant: \" ++ name);\n", .{type_name});
    try w.writeAll("    }\n");

    // Parameterized constructors.
    for (enumerants) |enumerant| {
        const parameters = enumerant.parameters orelse continue;
        if (parameters.len == 0) continue;
        const function_name = try lowerCamel(gpa, enumerant.enumerant);
        try w.print("\n    /// Constructs the `{s}` enumerant.\n    pub inline fn {s}(", .{ enumerant.enumerant, function_name });
        for (parameters, 0..) |parameter, index| {
            if (index != 0) try w.writeAll(", ");
            try w.print("{s}: ", .{try paramName(gpa, parameter, index)});
            try generateParameterType(w, gpa, ctx, parameter);
        }
        try w.writeAll(") @This() {\n");
        try w.print("        var self: @This() = .{{ .value = .{s} }};\n", .{try quoteIdent(gpa, enumerant.enumerant)});
        for (parameters, 0..) |parameter, index| {
            const name = try paramName(gpa, parameter, index);
            try w.print("        self.params[self.param_count] = {s};\n", .{try bitParamInitializer(gpa, ctx, parameter, name, index)});
            try w.writeAll("        self.param_count += 1;\n");
        }
        try w.writeAll("        return self;\n    }\n");
    }

    try w.writeAll("};\n\n");

    try w.print(
        \\
        \\/// Flag metadata for [`{s}`].
        \\pub const {s} = [_]BitFlag{{
        \\
    , .{ type_name, flags_name });
    for (enumerants) |enumerant| {
        const value = try enumerantValue(enumerant.value);
        try w.print("    .{{ .mask = {d}, .name = \"{s}\", .parameters = ", .{ value, enumerant.enumerant });
        const parameters = enumerant.parameters orelse &.{};
        if (parameters.len == 0) {
            try w.writeAll("&.{} },\n");
        } else {
            try w.writeAll("&.{\n");
            for (parameters) |parameter| {
                try w.writeAll("        .{ .kind = ");
                try generateBitParamKind(w, gpa, ctx, parameter);
                try w.writeAll(" },\n");
            }
            try w.writeAll("    } },\n");
        }
    }
    try w.writeAll("};\n\n");
}

fn generateBitEnum(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, kind: KindJson) !void {
    const enumerants = kind.enumerants orelse return;
    const type_name = try enumTypeName(gpa, kind.kind);
    const flags_name = try std.fmt.allocPrint(gpa, "{s}_flags", .{try snakeEscaped(gpa, kind.kind)});

    try w.writeAll("\n/// The SPIR-V `");
    try w.writeAll(kind.kind);
    try w.writeAll(
        \\` bit-enum operand type.
        \\///
        \\/// Use the generated constructor functions for flags that consume
        \\/// parameters, for example `ImageOperands.bias(...)`.
        \\pub const
    );
    try w.writeAll(" ");
    try w.writeAll(type_name);
    try w.writeAll(
        \\ = struct {
        \\    /// The raw bit mask.
        \\    mask: u32 = 0,
        \\    /// The number of initialized entries in `params`.
        \\    param_count: u8 = 0,
        \\    /// The parameters of the set flags, in increasing bit order.
        \\    params: [max_bit_params]types.BitParam = undefined,
        \\
        \\    /// No flags set.
        \\    pub const none: @This() = .{};
        \\
        \\    /// Builds a value from a raw mask and a parameter list.
        \\    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        \\        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        \\        @memcpy(self.params[0..parameters.len], parameters);
        \\        return self;
        \\    }
        \\
        \\    /// Combines two values, appending the parameters of `other`.
        \\    pub inline fn merge(self: @This(), other: @This()) @This() {
        \\        var result = self;
        \\        result.mask |= other.mask;
        \\        const count: usize = @as(usize, self.param_count) + other.param_count;
        \\        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        \\        result.param_count = @intCast(count);
        \\        return result;
        \\    }
        \\
        \\    /// Returns the parameters of this value.
        \\    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        \\        return self.params[0..self.param_count];
        \\    }
        \\
        \\    /// Converts an enum literal, enumeration value, integer mask, or a
        \\    /// value of this type into this type.
        \\    pub inline fn fromAny(value: anytype) @This() {
        \\        const T = @TypeOf(value);
        \\        if (T == @This()) return value;
        \\        return switch (@typeInfo(T)) {
        \\            .enum_literal => fromLiteral(@tagName(value)),
        \\            .@"enum" => .{ .mask = @intFromEnum(value) },
        \\            .int, .comptime_int => .{ .mask = @intCast(value) },
        \\            else => @compileError("Expected a
    );
    try w.writeAll(" `");
    try w.writeAll(type_name);
    try w.writeAll(
        \\` value, found '" ++ @typeName(T) ++ "'"),
        \\        };
        \\    }
        \\
        \\    inline fn fromLiteral(comptime name: []const u8) @This() {
        \\
    );

    for (enumerants) |enumerant| {
        const value = try enumerantValue(enumerant.value);
        const has_parameters = enumerant.parameters != null and enumerant.parameters.?.len > 0;
        try w.print("        if (comptime std.mem.eql(u8, name, \"{s}\")) {{\n", .{enumerant.enumerant});
        if (has_parameters) {
            try w.print("            @compileError(\"{s}.{s} requires parameters; use {s}.{s}(...) instead\");\n", .{
                type_name,
                enumerant.enumerant,
                type_name,
                try lowerCamel(gpa, enumerant.enumerant),
            });
        } else {
            try w.print("            return .{{ .mask = {d} }};\n", .{value});
        }
        try w.writeAll("        }\n");
    }
    try w.print("        @compileError(\"Unknown {s} enumerant: \" ++ name);\n", .{type_name});
    try w.writeAll("    }\n");

    // Parameterized constructors.
    for (enumerants) |enumerant| {
        const parameters = enumerant.parameters orelse continue;
        if (parameters.len == 0) continue;
        const function_name = try lowerCamel(gpa, enumerant.enumerant);
        const value = try enumerantValue(enumerant.value);
        try w.print("\n    /// Constructs the `{s}` flag.\n    pub inline fn {s}(", .{ enumerant.enumerant, function_name });
        for (parameters, 0..) |parameter, index| {
            if (index != 0) try w.writeAll(", ");
            if (index != 0) {} else {}
            try w.print("{s}: ", .{try paramName(gpa, parameter, index)});
            try generateParameterType(w, gpa, ctx, parameter);
        }
        try w.writeAll(") @This() {\n");
        try w.print("        var self: @This() = .{{ .mask = {d} }};\n", .{value});
        for (parameters, 0..) |parameter, index| {
            const name = try paramName(gpa, parameter, index);
            try w.print("        self.params[self.param_count] = {s};\n", .{try bitParamInitializer(gpa, ctx, parameter, name, index)});
            try w.writeAll("        self.param_count += 1;\n");
        }
        try w.writeAll("        return self;\n    }\n");
    }

    try w.writeAll("};\n\n");

    try w.print(
        \\
        \\/// Flag metadata for [`{s}`].
        \\pub const {s} = [_]BitFlag{{
        \\
    , .{ type_name, flags_name });
    for (enumerants) |enumerant| {
        const value = try enumerantValue(enumerant.value);
        try w.print("    .{{ .mask = {d}, .name = \"{s}\", .parameters = ", .{ value, enumerant.enumerant });
        const parameters = enumerant.parameters orelse &.{};
        if (parameters.len == 0) {
            try w.writeAll("&.{} },\n");
        } else {
            try w.writeAll("&.{\n");
            for (parameters) |parameter| {
                try w.writeAll("        .{ .kind = ");
                try generateBitParamKind(w, gpa, ctx, parameter);
                try w.writeAll(" },\n");
            }
            try w.writeAll("    } },\n");
        }
    }
    try w.writeAll("};\n\n");
}

fn generateParameterType(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, parameter: OperandJson) !void {
    const category = try categoryOf(ctx, parameter.kind);
    if (std.mem.eql(u8, category, "Id")) {
        try w.writeAll("anytype");
    } else if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, parameter.kind, "LiteralInteger")) {
            try w.writeAll("u32");
        } else if (std.mem.eql(u8, parameter.kind, "LiteralFloat")) {
            try w.writeAll("f32");
        } else if (std.mem.eql(u8, parameter.kind, "LiteralString")) {
            try w.writeAll("[]const u8");
        } else {
            try w.writeAll("anytype");
        }
    } else if (std.mem.eql(u8, category, "ValueEnum")) {
        if (try kindHasParameters(ctx, parameter.kind)) {
            try w.writeAll("anytype");
        } else {
            try w.writeAll(try enumTypeName(gpa, parameter.kind));
        }
    } else if (std.mem.eql(u8, category, "BitEnum")) {
        try w.writeAll(try enumTypeName(gpa, parameter.kind));
    } else {
        try w.writeAll("anytype");
    }
}

fn bitParamInitializer(gpa: Allocator, ctx: *Context, parameter: OperandJson, name: []const u8, index: usize) ![]const u8 {
    const category = try categoryOf(ctx, parameter.kind);
    _ = index;
    if (std.mem.eql(u8, category, "Id")) {
        return std.fmt.allocPrint(gpa, ".{{ .id = builders.id({s}) }}", .{name});
    }
    if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, parameter.kind, "LiteralFloat")) {
            return std.fmt.allocPrint(gpa, ".{{ .float = {s} }}", .{name});
        }
        if (std.mem.eql(u8, parameter.kind, "LiteralString")) {
            return std.fmt.allocPrint(gpa, ".{{ .string = {s} }}", .{name});
        }
        return std.fmt.allocPrint(gpa, ".{{ .literal = @intCast({s}) }}", .{name});
    }
    if (std.mem.eql(u8, category, "ValueEnum")) {
        return std.fmt.allocPrint(gpa, ".{{ .literal = @intFromEnum({s}) }}", .{name});
    }
    if (std.mem.eql(u8, category, "BitEnum")) {
        return std.fmt.allocPrint(gpa, ".{{ .literal = {s}.mask }}", .{name});
    }
    return std.fmt.allocPrint(gpa, ".{{ .literal = @intCast({s}) }}", .{name});
}

fn generateBitParamKind(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, parameter: OperandJson) !void {
    const category = try categoryOf(ctx, parameter.kind);
    if (std.mem.eql(u8, category, "Id")) {
        try w.writeAll(".id");
    } else if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, parameter.kind, "LiteralFloat")) {
            try w.writeAll(".literal_float");
        } else if (std.mem.eql(u8, parameter.kind, "LiteralString")) {
            try w.writeAll(".literal_string");
        } else {
            try w.writeAll(".literal_integer");
        }
    } else if (std.mem.eql(u8, category, "ValueEnum")) {
        try w.writeAll(".value_enum");
    } else {
        _ = gpa;
        try w.writeAll(".literal_integer");
    }
}

fn valueEnumNameOrNull(gpa: Allocator, ctx: *Context, kind_name: []const u8) !?[]const u8 {
    const kind = ctx.kinds.get(kind_name) orelse return null;
    if (!std.mem.eql(u8, kind.category, "ValueEnum")) return null;
    return try enumTypeName(gpa, kind_name);
}

fn generateOpcodes(io: std.Io, gpa: Allocator, ctx: *Context) !void {
    var out: std.Io.Writer.Allocating = .init(gpa);
    defer out.deinit();
    const w = &out.writer;

    try w.writeAll(
        \\//! Generated from `data/spirv.core.grammar.json`.
        \\//! Do not edit by hand; run `zig build generate` instead.
        \\
        \\const enums = @import("operand_kinds.zig");
        \\
        \\/// The number of operands an instruction operand may have.
        \\pub const Quantifier = enum(u2) {
        \\    one,
        \\    optional,
        \\    variadic,
        \\};
        \\
        \\/// An operand slot of an instruction.
        \\pub const Operand = struct {
        \\    /// The operand kind.
        \\    kind: enums.Kind,
        \\    /// How often the operand may appear.
        \\    quantifier: Quantifier = .one,
        \\};
        \\
        \\/// The name and operand layout of a SPIR-V instruction.
        \\pub const InstructionInfo = struct {
        \\    /// The numeric SPIR-V opcode.
        \\    opcode: Opcode,
        \\    /// The specification mnemonic.
        \\    name: []const u8,
        \\    /// The operands, in specification order.
        \\    operands: []const Operand,
        \\};
        \\
        \\/// The numeric SPIR-V opcode of an instruction.
        \\pub const Opcode = enum(u16) {
        \\
    );

    for (ctx.instructions) |instruction| {
        try w.print("    {s} = {d},\n", .{ instruction.opname, instruction.opcode });
    }
    try w.writeAll("};\n\n");

    try w.writeAll(
        \\/// Instruction metadata, sorted by opcode. The declaration order matches
        \\/// the tag order of `instruction.Instruction`.
        \\pub const infos = [_]InstructionInfo{
        \\
    );

    for (ctx.instructions) |instruction| {
        try w.print("    .{{ .opcode = .{s}, .name = \"{s}\", .operands = ", .{ instruction.opname, instruction.opname });
        const operands = instruction.operands orelse &.{};
        if (operands.len == 0) {
            try w.writeAll("&.{} },\n");
        } else {
            try w.writeAll("&.{\n");
            for (operands) |operand| {
                const kind_name = try snakeEscaped(gpa, operand.kind);
                try w.print("        .{{ .kind = .{s}, .quantifier = .{s} }},\n", .{
                    kind_name,
                    try quantifierField(operand.quantifier),
                });
            }
            try w.writeAll("    } },\n");
        }
    }
    try w.writeAll("};\n\n");

    try w.writeAll(
        \\/// Returns the metadata of the instruction with the given union tag
        \\/// index.
        \\pub inline fn infoForTag(tag_index: u16) *const InstructionInfo {
        \\    return &infos[tag_index];
        \\}
        \\
        \\/// Returns the metadata for `opcode`.
        \\pub fn infoForOpcode(opcode: Opcode) *const InstructionInfo {
        \\    var low: usize = 0;
        \\    var high: usize = infos.len;
        \\    while (low < high) {
        \\        const middle = low + (high - low) / 2;
        \\        const candidate = @intFromEnum(infos[middle].opcode);
        \\        if (candidate == @intFromEnum(opcode)) return &infos[middle];
        \\        if (candidate < @intFromEnum(opcode)) {
        \\            low = middle + 1;
        \\        } else {
        \\            high = middle;
        \\        }
        \\    }
        \\    unreachable;
        \\}
        \\
        \\/// Converts a numeric opcode into an [`Opcode`].
        \\pub fn opcodeFromInt(value: u16) ?Opcode {
        \\    var low: usize = 0;
        \\    var high: usize = infos.len;
        \\    while (low < high) {
        \\        const middle = low + (high - low) / 2;
        \\        const candidate = @intFromEnum(infos[middle].opcode);
        \\        if (candidate == value) return infos[middle].opcode;
        \\        if (candidate < value) {
        \\            low = middle + 1;
        \\        } else {
        \\            high = middle;
        \\        }
        \\    }
        \\    return null;
        \\}
        \\
        \\/// Returns the specification mnemonic of `opcode`.
        \\pub inline fn nameOf(opcode: Opcode) []const u8 {
        \\    return infoForOpcode(opcode).name;
        \\}
        \\
        \\/// Returns whether `value` is a known SPIR-V opcode.
        \\pub inline fn isValidOpcode(value: u16) bool {
        \\    return opcodeFromInt(value) != null;
        \\}
        \\
    );

    try writeFile(io, "src/spirv/generated/opcodes.zig", out.written());
}

fn generateInstruction(io: std.Io, gpa: Allocator, ctx: *Context) !void {
    var out: std.Io.Writer.Allocating = .init(gpa);
    defer out.deinit();
    const w = &out.writer;

    try w.writeAll(
        \\//! Generated from `data/spirv.core.grammar.json`.
        \\//! Do not edit by hand; run `zig build generate` instead.
        \\
        \\const std = @import("std");
        \\const enums = @import("operand_kinds.zig");
        \\const opcodes = @import("opcodes.zig");
        \\const builders = @import("../builders.zig");
        \\const types = @import("../operand_types.zig");
        \\
        \\/// A symbolic SPIR-V instruction.
        \\///
        \\/// Instructions without operands are represented as void union fields,
        \\/// while instructions with operands are constructed through functions
        \\/// named after the instruction mnemonic.
        \\pub const Instruction = union(enum(u16)) {
        \\
    );

    for (ctx.instructions) |instruction| {
        const operands = instruction.operands orelse &.{};
        const has_operands = operands.len != 0;
        const field_name = try instructionFieldName(gpa, instruction, operands);
        if (!has_operands) {
            try w.print("    /// The `{s}` instruction.\n    {s},\n", .{ instruction.opname, field_name });
        } else {
            try w.print("    /// Payload of the `{s}` instruction.\n    {s}: struct {{\n", .{ instruction.opname, field_name });
            try w.print("        /// The `{s}` instruction operands.\n", .{instruction.opname});
            const names = try operandFieldNames(gpa, instruction);
            for (operands, 0..) |operand, index| {
                try w.print("        {s}: ", .{names[index]});
                try generatePayloadType(w, gpa, ctx, operand);
                const quantifier = operand.quantifier orelse "";
                if (std.mem.eql(u8, quantifier, "?")) {
                    try w.writeAll(" = null");
                } else if (std.mem.eql(u8, quantifier, "*")) {
                    try w.writeAll(" = &.{}");
                }
                try w.writeAll(",\n");
            }
            try w.writeAll("    },\n");
        }
    }

    // Constructors. The required-operand constructor follows the user-facing
    // convention of putting the result identifier before the result type.
    for (ctx.instructions) |instruction| {
        const operands = instruction.operands orelse &.{};
        if (operands.len == 0) continue;
        const field_name = try instructionFieldName(gpa, instruction, operands);
        const names = try operandFieldNames(gpa, instruction);
        const has_tail = hasTrailingOptionalOrVariadic(operands);
        const required_order = try buildParamOrder(gpa, operands, false);
        try generateConstructor(w, gpa, ctx, instruction, field_name, names, operands, required_order, false);
        if (has_tail) {
            const full_order = try buildParamOrder(gpa, operands, true);
            try generateConstructor(w, gpa, ctx, instruction, field_name, names, operands, full_order, true);
        }
    }

    try w.writeAll(
        \\};
        \\
        \\test "instruction metadata matches the union tag count" {
        \\    try std.testing.expectEqual(
        \\        @typeInfo(Instruction).@"union".field_types.len,
        \\        opcodes.infos.len,
        \\    );
        \\}
        \\
    );

    try writeFile(io, "src/spirv/generated/instruction.zig", out.written());
}

fn generateConstructor(
    w: *std.Io.Writer,
    gpa: Allocator,
    ctx: *Context,
    instruction: InstructionJson,
    field_name: []const u8,
    names: []const []const u8,
    operands: []const OperandJson,
    order: []const usize,
    full: bool,
) !void {
    const function_name = if (full)
        try std.fmt.allocPrint(gpa, "{s}Full", .{instruction.opname})
    else
        instruction.opname;
    try w.writeAll("\n    /// Constructs the `");
    try w.writeAll(instruction.opname);
    try w.writeAll("` instruction with ");
    try w.writeAll(if (full) "all operands." else "the required operands.");
    try w.writeAll("\n    pub inline fn ");
    try w.writeAll(function_name);
    try w.writeAll("(");
    for (order, 0..) |operand_index, position| {
        if (position != 0) try w.writeAll(", ");
        try w.print("{s}: ", .{names[operand_index]});
        try generateParameterTypeForInstruction(w, gpa, ctx, operands[operand_index]);
    }
    try w.writeAll(") Instruction {\n        return .{ .");
    try w.writeAll(field_name);
    try w.writeAll(" = .{\n");
    for (operands, 0..) |operand, index| {
        if (!containsIndex(order, index)) continue;
        try w.print("            .{s} = ", .{names[index]});
        try generateConstructorValue(w, gpa, ctx, operand, names[index]);
        try w.writeAll(",\n");
    }
    try w.writeAll("        } };\n    }\n");
}

fn containsIndex(haystack: []const usize, needle: usize) bool {
    for (haystack) |value| {
        if (value == needle) return true;
    }
    return false;
}

fn hasTrailingOptionalOrVariadic(operands: []const OperandJson) bool {
    for (operands) |operand| {
        const quantifier = operand.quantifier orelse "";
        if (std.mem.eql(u8, quantifier, "?") or std.mem.eql(u8, quantifier, "*")) return true;
    }
    return false;
}

fn buildParamOrder(gpa: Allocator, operands: []const OperandJson, include_tail: bool) ![]const usize {
    var order: std.ArrayList(usize) = .empty;
    var result_index: ?usize = null;
    var result_type_index: ?usize = null;
    for (operands, 0..) |operand, index| {
        if (std.mem.eql(u8, operand.kind, "IdResult")) result_index = index;
        if (std.mem.eql(u8, operand.kind, "IdResultType")) result_type_index = index;
    }
    if (result_index) |index| try order.append(gpa, index);
    if (result_type_index) |index| try order.append(gpa, index);
    for (operands, 0..) |operand, index| {
        if (index == result_index or index == result_type_index) continue;
        const quantifier = operand.quantifier orelse "";
        const is_tail = std.mem.eql(u8, quantifier, "?") or std.mem.eql(u8, quantifier, "*");
        if (is_tail and !include_tail) continue;
        try order.append(gpa, index);
    }
    return order.toOwnedSlice(gpa);
}

fn generateConstructorTests(io: std.Io, gpa: Allocator, ctx: *Context) !void {
    var out: std.Io.Writer.Allocating = .init(gpa);
    defer out.deinit();
    const w = &out.writer;

    try w.writeAll(
        \\//! Generated from `data/spirv.core.grammar.json`.
        \\//! Do not edit by hand; run `zig build generate` instead.
        \\//!
        \\//! Exhaustive compile-only constructor tests. These are not part of the
        \\//! default test suite because they are memory-intensive; run
        \\//! `zig build test-exhaustive` to execute them.
        \\
        \\const std = @import("std");
        \\const enums = @import("operand_kinds.zig");
        \\const Instruction = @import("instruction.zig").Instruction;
        \\
    );

    var test_open = false;
    for (ctx.instructions, 0..) |instruction, instruction_index| {
        const operands = instruction.operands orelse &.{};
        if (operands.len == 0) continue;
        if (!test_open or instruction_index % 48 == 0) {
            if (test_open) try w.writeAll("}\n");
            try w.print("\ntest \"generated constructors are analyzable {d}\" {{\n    @setEvalBranchQuota(4_000_000);\n", .{instruction_index});
            test_open = true;
        }
        const required_order = try buildParamOrder(gpa, operands, false);
        try w.print("    _ = Instruction.{s}(", .{instruction.opname});
        for (required_order, 0..) |operand_index, position| {
            if (position != 0) try w.writeAll(", ");
            try generateDummyArgument(w, gpa, ctx, operands[operand_index]);
        }
        try w.writeAll(");\n");
        if (hasTrailingOptionalOrVariadic(operands)) {
            const full_order = try buildParamOrder(gpa, operands, true);
            try w.print("    _ = Instruction.{s}Full(", .{instruction.opname});
            for (full_order, 0..) |operand_index, position| {
                if (position != 0) try w.writeAll(", ");
                try generateDummyArgument(w, gpa, ctx, operands[operand_index]);
            }
            try w.writeAll(");\n");
        }
    }
    if (test_open) try w.writeAll("}\n");

    try writeFile(io, "src/spirv/generated/constructor_tests.zig", out.written());
}

fn generateDummyArgument(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, operand: OperandJson) !void {
    const quantifier = operand.quantifier orelse "";
    if (std.mem.eql(u8, quantifier, "?")) {
        try w.writeAll("null");
        return;
    }
    if (std.mem.eql(u8, quantifier, "*")) {
        try w.writeAll(".{}");
        return;
    }
    const category = try categoryOf(ctx, operand.kind);
    if (std.mem.eql(u8, category, "Id")) {
        try w.writeAll(".x");
        return;
    }
    if (std.mem.eql(u8, category, "ValueEnum")) {
        const kind = ctx.kinds.get(operand.kind).?;
        const first = kind.enumerants.?[0].enumerant;
        if (try kindHasParameters(ctx, operand.kind)) {
            try w.print("enums.{s}.fromRaw(.{s}, &.{{}})", .{ try enumTypeName(gpa, operand.kind), try quoteIdent(gpa, first) });
        } else {
            try w.print(".{s}", .{try quoteIdent(gpa, first)});
        }
        return;
    }
    if (std.mem.eql(u8, category, "BitEnum")) {
        try w.print("enums.{s}.none", .{try enumTypeName(gpa, operand.kind)});
        return;
    }
    if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, operand.kind, "LiteralString")) {
            try w.writeAll("\"x\"");
        } else if (std.mem.eql(u8, operand.kind, "LiteralSpecConstantOpInteger")) {
            try w.writeAll(".OpNop");
        } else {
            try w.writeAll("0");
        }
        return;
    }
    if (std.mem.eql(u8, operand.kind, "PairLiteralIntegerIdRef")) {
        try w.writeAll(".{ 0, .x }");
    } else if (std.mem.eql(u8, operand.kind, "PairIdRefLiteralInteger")) {
        try w.writeAll(".{ .x, 0 }");
    } else if (std.mem.eql(u8, operand.kind, "PairIdRefIdRef")) {
        try w.writeAll(".{ .x, .x }");
    } else {
        try w.writeAll(".{}");
    }
}

fn generatePayloadType(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, operand: OperandJson) !void {
    const base = try basePayloadType(gpa, ctx, operand.kind);
    const quantifier = operand.quantifier orelse "";
    if (std.mem.eql(u8, quantifier, "?")) {
        try w.print("?{s}", .{base});
    } else if (std.mem.eql(u8, quantifier, "*")) {
        try w.print("[]const {s}", .{base});
    } else {
        try w.writeAll(base);
    }
}

fn basePayloadType(gpa: Allocator, ctx: *Context, kind_name: []const u8) ![]const u8 {
    const category = try categoryOf(ctx, kind_name);
    if (std.mem.eql(u8, category, "Id")) return "types.Id";
    if (std.mem.eql(u8, category, "ValueEnum")) return std.fmt.allocPrint(gpa, "enums.{s}", .{try enumTypeName(gpa, kind_name)});
    if (std.mem.eql(u8, category, "BitEnum")) return std.fmt.allocPrint(gpa, "enums.{s}", .{try enumTypeName(gpa, kind_name)});
    if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, kind_name, "LiteralInteger") or std.mem.eql(u8, kind_name, "LiteralExtInstInteger")) return "u32";
        if (std.mem.eql(u8, kind_name, "LiteralFloat")) return "f32";
        if (std.mem.eql(u8, kind_name, "LiteralString")) return "[]const u8";
        if (std.mem.eql(u8, kind_name, "LiteralContextDependentNumber")) return "types.Number";
        if (std.mem.eql(u8, kind_name, "LiteralSpecConstantOpInteger")) return "opcodes.Opcode";
        return "u32";
    }
    if (std.mem.eql(u8, category, "Composite")) {
        return std.fmt.allocPrint(gpa, "types.{s}", .{kind_name});
    }
    @panic("unreachable");
}

fn generateParameterTypeForInstruction(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, operand: OperandJson) !void {
    const category = try categoryOf(ctx, operand.kind);
    const quantifier = operand.quantifier orelse "";
    const is_optional = std.mem.eql(u8, quantifier, "?");
    const is_variadic = std.mem.eql(u8, quantifier, "*");

    if (std.mem.eql(u8, category, "Id")) {
        try w.writeAll("anytype");
        return;
    }
    if (is_variadic) {
        try w.writeAll("anytype");
        return;
    }
    if (std.mem.eql(u8, category, "ValueEnum")) {
        if (is_optional) {
            try w.writeAll("?");
            try w.print("enums.{s}", .{try enumTypeName(gpa, operand.kind)});
            return;
        }
        if (try kindHasParameters(ctx, operand.kind)) {
            try w.writeAll("anytype");
        } else {
            try w.print("enums.{s}", .{try enumTypeName(gpa, operand.kind)});
        }
        return;
    }
    if (std.mem.eql(u8, category, "BitEnum")) {
        try w.writeAll("anytype");
        return;
    }
    if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, operand.kind, "LiteralString")) {
            if (is_optional) try w.writeAll("?");
            try w.writeAll("[]const u8");
            return;
        }
        if (std.mem.eql(u8, operand.kind, "LiteralFloat")) {
            if (is_optional) try w.writeAll("?");
            try w.writeAll("f32");
            return;
        }
        if (std.mem.eql(u8, operand.kind, "LiteralInteger") or std.mem.eql(u8, operand.kind, "LiteralExtInstInteger")) {
            if (is_optional) try w.writeAll("?");
            try w.writeAll("u32");
            return;
        }
        if (std.mem.eql(u8, operand.kind, "LiteralSpecConstantOpInteger")) {
            if (is_optional) try w.writeAll("?");
            try w.writeAll("opcodes.Opcode");
            return;
        }
        try w.writeAll("anytype");
        return;
    }
    if (std.mem.eql(u8, category, "Composite")) {
        try w.writeAll("anytype");
        return;
    }
    @panic("unreachable");
}

fn generateConstructorValue(w: *std.Io.Writer, gpa: Allocator, ctx: *Context, operand: OperandJson, name: []const u8) !void {
    const category = try categoryOf(ctx, operand.kind);
    const quantifier = operand.quantifier orelse "";
    const is_optional = std.mem.eql(u8, quantifier, "?");
    const is_variadic = std.mem.eql(u8, quantifier, "*");

    if (is_variadic) {
        if (std.mem.eql(u8, category, "Id")) {
            try w.print("builders.idSlice({s})", .{name});
            return;
        }
        if (std.mem.eql(u8, category, "ValueEnum")) {
            try w.print("builders.enumSlice(enums.{s}, {s})", .{ try enumTypeName(gpa, operand.kind), name });
            return;
        }
        if (std.mem.eql(u8, category, "Literal")) {
            try w.print("builders.u32Slice({s})", .{name});
            return;
        }
        if (std.mem.eql(u8, operand.kind, "PairLiteralIntegerIdRef")) {
            try w.print("builders.pairLiteralIdSlice({s})", .{name});
            return;
        }
        if (std.mem.eql(u8, operand.kind, "PairIdRefLiteralInteger")) {
            try w.print("builders.pairIdLiteralSlice({s})", .{name});
            return;
        }
        if (std.mem.eql(u8, operand.kind, "PairIdRefIdRef")) {
            try w.print("builders.pairIdIdSlice({s})", .{name});
            return;
        }
        try w.writeAll(name);
        return;
    }
    if (std.mem.eql(u8, category, "Id")) {
        if (is_optional) {
            try w.print("builders.optId({s})", .{name});
        } else {
            try w.print("builders.id({s})", .{name});
        }
        return;
    }
    if (std.mem.eql(u8, category, "ValueEnum")) {
        if (try kindHasParameters(ctx, operand.kind)) {
            try w.print("enums.{s}.fromAny({s})", .{ try enumTypeName(gpa, operand.kind), name });
        } else {
            try w.writeAll(name);
        }
        return;
    }
    if (std.mem.eql(u8, category, "BitEnum")) {
        if (is_optional) {
            try w.print("builders.optBit(enums.{s}, {s})", .{ try enumTypeName(gpa, operand.kind), name });
        } else {
            try w.print("enums.{s}.fromAny({s})", .{ try enumTypeName(gpa, operand.kind), name });
        }
        return;
    }
    if (std.mem.eql(u8, category, "Literal")) {
        if (std.mem.eql(u8, operand.kind, "LiteralContextDependentNumber")) {
            try w.print("builders.number({s})", .{name});
        } else {
            try w.writeAll(name);
        }
        return;
    }
    if (std.mem.eql(u8, category, "Composite")) {
        if (std.mem.eql(u8, operand.kind, "PairLiteralIntegerIdRef")) {
            try w.print("builders.pairLiteralId({s})", .{name});
        } else if (std.mem.eql(u8, operand.kind, "PairIdRefLiteralInteger")) {
            try w.print("builders.pairIdLiteral({s})", .{name});
        } else if (std.mem.eql(u8, operand.kind, "PairIdRefIdRef")) {
            try w.print("builders.pairIdId({s})", .{name});
        } else {
            try w.writeAll(name);
        }
        return;
    }
    @panic("unreachable");
}

fn instructionFieldName(gpa: Allocator, instruction: InstructionJson, operands: []const OperandJson) ![]const u8 {
    if (operands.len == 0) return instruction.opname;
    const without_prefix = instruction.opname[2..];
    return try snakeEscaped(gpa, without_prefix);
}

fn operandFieldNames(gpa: Allocator, instruction: InstructionJson) ![]const []const u8 {
    const operands = instruction.operands orelse return &.{};
    const names = try gpa.alloc([]const u8, operands.len);
    var seen = std.StringHashMap(void).init(gpa);
    for (operands, 0..) |operand, index| {
        const raw = operand.name orelse operand.kind;
        var base = try snakeEscaped(gpa, raw);
        if (std.mem.eql(u8, base, "")) base = try snakeEscaped(gpa, operand.kind);
        var candidate = base;
        var suffix: usize = 2;
        while (seen.contains(candidate)) : (suffix += 1) {
            candidate = try std.fmt.allocPrint(gpa, "{s}_{d}", .{ base, suffix });
        }
        try seen.put(candidate, {});
        names[index] = candidate;
    }
    return names;
}

fn paramName(gpa: Allocator, parameter: OperandJson, index: usize) ![]const u8 {
    const raw = parameter.name orelse parameter.kind;
    const base = try snakeEscaped(gpa, raw);
    if (index == 0) return std.fmt.allocPrint(gpa, "{s}_value", .{base});
    return std.fmt.allocPrint(gpa, "{s}_value_{d}", .{ base, index + 1 });
}

fn quantifierField(quantifier: ?[]const u8) ![]const u8 {
    const value = quantifier orelse "";
    if (std.mem.eql(u8, value, "?")) return "optional";
    if (std.mem.eql(u8, value, "*")) return "variadic";
    return "one";
}

fn categoryField(category: []const u8) []const u8 {
    if (std.mem.eql(u8, category, "Id")) return "id";
    if (std.mem.eql(u8, category, "Literal")) return "literal";
    if (std.mem.eql(u8, category, "ValueEnum")) return "value_enum";
    if (std.mem.eql(u8, category, "BitEnum")) return "bit_enum";
    if (std.mem.eql(u8, category, "Composite")) return "composite";
    @panic("unknown operand kind category");
}

fn enumTypeName(gpa: Allocator, kind_name: []const u8) ![]const u8 {
    return snakeToCamel(gpa, kind_name);
}

fn snakeToCamel(gpa: Allocator, name: []const u8) ![]const u8 {
    var result: std.ArrayList(u8) = .empty;
    var capitalize = true;
    for (name) |character| {
        if (character == '_') {
            capitalize = true;
            continue;
        }
        if (capitalize) {
            try result.append(gpa, std.ascii.toUpper(character));
            capitalize = false;
        } else {
            try result.append(gpa, character);
        }
    }
    return result.toOwnedSlice(gpa);
}

fn lowerCamel(gpa: Allocator, name: []const u8) ![]const u8 {
    var result: std.ArrayList(u8) = .empty;
    var index: usize = 0;
    while (index < name.len and std.ascii.isUpper(name[index])) : (index += 1) {
        try result.append(gpa, std.ascii.toLower(name[index]));
    }
    if (index < name.len) {
        try result.appendSlice(gpa, name[index..]);
    }
    if (result.items.len == 0) return "_";
    return result.toOwnedSlice(gpa);
}

fn snakeEscaped(gpa: Allocator, name: []const u8) ![]const u8 {
    var result: std.ArrayList(u8) = .empty;
    var previous: u8 = 0;
    for (name, 0..) |character, index| {
        if (std.ascii.isAlphanumeric(character)) {
            if (std.ascii.isUpper(character)) {
                if (result.items.len != 0) {
                    if (std.ascii.isLower(previous) or std.ascii.isDigit(previous)) {
                        try result.append(gpa, '_');
                    } else if (std.ascii.isUpper(previous) and index + 1 < name.len and std.ascii.isLower(name[index + 1])) {
                        try result.append(gpa, '_');
                    }
                }
                try result.append(gpa, std.ascii.toLower(character));
            } else {
                try result.append(gpa, character);
            }
        } else if (result.items.len != 0 and result.items[result.items.len - 1] != '_') {
            try result.append(gpa, '_');
        }
        previous = character;
    }
    while (result.items.len != 0 and result.items[result.items.len - 1] == '_') {
        _ = result.pop();
    }
    if (result.items.len == 0) {
        try result.append(gpa, '_');
    }
    if (std.ascii.isDigit(result.items[0])) {
        try result.insert(gpa, 0, '_');
    }
    if (isKeyword(result.items)) {
        try result.append(gpa, '_');
    }
    return result.toOwnedSlice(gpa);
}

fn quoteIdent(gpa: Allocator, name: []const u8) ![]const u8 {
    if (isValidIdent(name) and !isKeyword(name)) return name;
    return std.fmt.allocPrint(gpa, "@\"{s}\"", .{name});
}

fn isValidIdent(name: []const u8) bool {
    if (name.len == 0) return false;
    if (!std.ascii.isAlphabetic(name[0]) and name[0] != '_') return false;
    for (name[1..]) |character| {
        if (!std.ascii.isAlphanumeric(character) and character != '_') return false;
    }
    return true;
}

fn isKeyword(name: []const u8) bool {
    const keywords = [_][]const u8{
        "addrspace", "align",       "allowzero",   "and",      "anyframe",  "anytype",     "asm",            "async",
        "await",     "break",       "callconv",    "catch",    "comptime",  "const",       "continue",       "defer",
        "else",      "enum",        "errdefer",    "error",    "export",    "extern",      "fn",             "for",
        "if",        "inline",      "linksection", "noalias",  "noinline",  "nosuspend",   "opaque",         "or",
        "orelse",    "packed",      "pub",         "resume",   "return",    "struct",      "suspend",        "switch",
        "test",      "threadlocal", "try",         "type",     "union",     "unreachable", "usingnamespace", "var",
        "volatile",  "void",        "bool",        "noreturn", "anyopaque", "while",
    };
    for (keywords) |keyword| {
        if (std.mem.eql(u8, name, keyword)) return true;
    }
    return false;
}

fn writeFile(io: std.Io, path: []const u8, data: []const u8) !void {
    try std.Io.Dir.cwd().writeFile(io, .{ .sub_path = path, .data = data });
}
