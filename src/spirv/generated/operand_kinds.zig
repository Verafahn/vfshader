//! Generated from `data/spirv.core.grammar.json`.
//! Do not edit by hand; run `zig build generate` instead.

const std = @import("std");
const builders = @import("../builders.zig");
const types = @import("../operand_types.zig");

/// The category of a SPIR-V operand kind.
pub const Category = enum(u3) {
    id,
    literal,
    value_enum,
    bit_enum,
    composite,
};

/// A SPIR-V operand kind.
pub const Kind = enum(u8) {
    image_operands = 0,
    fp_fast_math_mode = 1,
    selection_control = 2,
    loop_control = 3,
    function_control = 4,
    memory_semantics = 5,
    memory_access = 6,
    kernel_profiling_info = 7,
    ray_flags = 8,
    fragment_shading_rate = 9,
    raw_access_chain_operands = 10,
    source_language = 11,
    execution_model = 12,
    addressing_model = 13,
    memory_model = 14,
    execution_mode = 15,
    storage_class = 16,
    dim = 17,
    sampler_addressing_mode = 18,
    sampler_filter_mode = 19,
    image_format = 20,
    image_channel_order = 21,
    image_channel_data_type = 22,
    fp_rounding_mode = 23,
    fp_denorm_mode = 24,
    quantization_modes = 25,
    fp_operation_mode = 26,
    overflow_modes = 27,
    linkage_type = 28,
    access_qualifier = 29,
    host_access_qualifier = 30,
    function_parameter_attribute = 31,
    decoration = 32,
    built_in = 33,
    scope = 34,
    group_operation = 35,
    kernel_enqueue_flags = 36,
    capability = 37,
    ray_query_intersection = 38,
    ray_query_committed_intersection_type = 39,
    ray_query_candidate_intersection_type = 40,
    packed_vector_format = 41,
    cooperative_matrix_operands = 42,
    cooperative_matrix_layout = 43,
    cooperative_matrix_use = 44,
    cooperative_matrix_reduce = 45,
    tensor_clamp_mode = 46,
    tensor_addressing_operands = 47,
    initialization_mode_qualifier = 48,
    load_cache_control = 49,
    store_cache_control = 50,
    named_maximum_number_of_registers = 51,
    matrix_multiply_accumulate_operands = 52,
    fp_encoding = 53,
    cooperative_vector_matrix_layout = 54,
    component_type = 55,
    gather_modes = 56,
    access_shape = 57,
    id_result_type = 58,
    id_result = 59,
    id_memory_semantics = 60,
    id_scope = 61,
    id_ref = 62,
    literal_integer = 63,
    literal_string = 64,
    literal_float = 65,
    literal_context_dependent_number = 66,
    literal_ext_inst_integer = 67,
    literal_spec_constant_op_integer = 68,
    pair_literal_integer_id_ref = 69,
    pair_id_ref_literal_integer = 70,
    pair_id_ref_id_ref = 71,
    tensor_operands = 72,
};

/// Static information about an operand kind.
pub const Info = struct {
    /// The name used by the SPIR-V specification.
    name: []const u8,
    /// The category of the kind.
    category: Category,
};

/// Information for every operand kind, indexed by [`Kind`].
pub const infos = [_]Info{
    .{ .name = "ImageOperands", .category = .bit_enum },
    .{ .name = "FPFastMathMode", .category = .bit_enum },
    .{ .name = "SelectionControl", .category = .bit_enum },
    .{ .name = "LoopControl", .category = .bit_enum },
    .{ .name = "FunctionControl", .category = .bit_enum },
    .{ .name = "MemorySemantics", .category = .bit_enum },
    .{ .name = "MemoryAccess", .category = .bit_enum },
    .{ .name = "KernelProfilingInfo", .category = .bit_enum },
    .{ .name = "RayFlags", .category = .bit_enum },
    .{ .name = "FragmentShadingRate", .category = .bit_enum },
    .{ .name = "RawAccessChainOperands", .category = .bit_enum },
    .{ .name = "SourceLanguage", .category = .value_enum },
    .{ .name = "ExecutionModel", .category = .value_enum },
    .{ .name = "AddressingModel", .category = .value_enum },
    .{ .name = "MemoryModel", .category = .value_enum },
    .{ .name = "ExecutionMode", .category = .value_enum },
    .{ .name = "StorageClass", .category = .value_enum },
    .{ .name = "Dim", .category = .value_enum },
    .{ .name = "SamplerAddressingMode", .category = .value_enum },
    .{ .name = "SamplerFilterMode", .category = .value_enum },
    .{ .name = "ImageFormat", .category = .value_enum },
    .{ .name = "ImageChannelOrder", .category = .value_enum },
    .{ .name = "ImageChannelDataType", .category = .value_enum },
    .{ .name = "FPRoundingMode", .category = .value_enum },
    .{ .name = "FPDenormMode", .category = .value_enum },
    .{ .name = "QuantizationModes", .category = .value_enum },
    .{ .name = "FPOperationMode", .category = .value_enum },
    .{ .name = "OverflowModes", .category = .value_enum },
    .{ .name = "LinkageType", .category = .value_enum },
    .{ .name = "AccessQualifier", .category = .value_enum },
    .{ .name = "HostAccessQualifier", .category = .value_enum },
    .{ .name = "FunctionParameterAttribute", .category = .value_enum },
    .{ .name = "Decoration", .category = .value_enum },
    .{ .name = "BuiltIn", .category = .value_enum },
    .{ .name = "Scope", .category = .value_enum },
    .{ .name = "GroupOperation", .category = .value_enum },
    .{ .name = "KernelEnqueueFlags", .category = .value_enum },
    .{ .name = "Capability", .category = .value_enum },
    .{ .name = "RayQueryIntersection", .category = .value_enum },
    .{ .name = "RayQueryCommittedIntersectionType", .category = .value_enum },
    .{ .name = "RayQueryCandidateIntersectionType", .category = .value_enum },
    .{ .name = "PackedVectorFormat", .category = .value_enum },
    .{ .name = "CooperativeMatrixOperands", .category = .bit_enum },
    .{ .name = "CooperativeMatrixLayout", .category = .value_enum },
    .{ .name = "CooperativeMatrixUse", .category = .value_enum },
    .{ .name = "CooperativeMatrixReduce", .category = .bit_enum },
    .{ .name = "TensorClampMode", .category = .value_enum },
    .{ .name = "TensorAddressingOperands", .category = .bit_enum },
    .{ .name = "InitializationModeQualifier", .category = .value_enum },
    .{ .name = "LoadCacheControl", .category = .value_enum },
    .{ .name = "StoreCacheControl", .category = .value_enum },
    .{ .name = "NamedMaximumNumberOfRegisters", .category = .value_enum },
    .{ .name = "MatrixMultiplyAccumulateOperands", .category = .bit_enum },
    .{ .name = "FPEncoding", .category = .value_enum },
    .{ .name = "CooperativeVectorMatrixLayout", .category = .value_enum },
    .{ .name = "ComponentType", .category = .value_enum },
    .{ .name = "GatherModes", .category = .value_enum },
    .{ .name = "AccessShape", .category = .value_enum },
    .{ .name = "IdResultType", .category = .id },
    .{ .name = "IdResult", .category = .id },
    .{ .name = "IdMemorySemantics", .category = .id },
    .{ .name = "IdScope", .category = .id },
    .{ .name = "IdRef", .category = .id },
    .{ .name = "LiteralInteger", .category = .literal },
    .{ .name = "LiteralString", .category = .literal },
    .{ .name = "LiteralFloat", .category = .literal },
    .{ .name = "LiteralContextDependentNumber", .category = .literal },
    .{ .name = "LiteralExtInstInteger", .category = .literal },
    .{ .name = "LiteralSpecConstantOpInteger", .category = .literal },
    .{ .name = "PairLiteralIntegerIdRef", .category = .composite },
    .{ .name = "PairIdRefLiteralInteger", .category = .composite },
    .{ .name = "PairIdRefIdRef", .category = .composite },
    .{ .name = "TensorOperands", .category = .bit_enum },
};

/// Returns the category of `kind`.
pub inline fn categoryOf(kind: Kind) Category {
    return infos[@backingInt(kind)].category;
}

/// Returns the specification name of `kind`.
pub inline fn nameOf(kind: Kind) []const u8 {
    return infos[@backingInt(kind)].name;
}

/// Information about a parameter of a parameterized bit-enum flag.
pub const BitParamInfo = struct {
    /// The kind of the parameter.
    kind: BitParamKind,
};

/// The kind of a parameter of a parameterized bit-enum flag.
pub const BitParamKind = enum {
    id,
    literal_integer,
    literal_float,
    literal_string,
    value_enum,
};

/// A named flag of a bit-enum operand kind.
pub const BitFlag = struct {
    /// The bit mask of the flag.
    mask: u32,
    /// The specification name of the flag.
    name: []const u8,
    /// Parameters consumed by the flag, in specification order.
    parameters: []const BitParamInfo = &.{},
};

/// The maximum number of parameters accepted by any bit-enum value.
pub const max_bit_params = 8;

/// The maximum number of parameters accepted by any parameterized
/// value-enum value.
pub const max_value_params = 4;

/// The SPIR-V `ImageOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const ImageOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `ImageOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Bias")) {
            @compileError("ImageOperands.Bias requires parameters; use ImageOperands.bias(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Lod")) {
            @compileError("ImageOperands.Lod requires parameters; use ImageOperands.lod(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Grad")) {
            @compileError("ImageOperands.Grad requires parameters; use ImageOperands.grad(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ConstOffset")) {
            @compileError("ImageOperands.ConstOffset requires parameters; use ImageOperands.constOffset(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Offset")) {
            @compileError("ImageOperands.Offset requires parameters; use ImageOperands.offset(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ConstOffsets")) {
            @compileError("ImageOperands.ConstOffsets requires parameters; use ImageOperands.constOffsets(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Sample")) {
            @compileError("ImageOperands.Sample requires parameters; use ImageOperands.sample(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MinLod")) {
            @compileError("ImageOperands.MinLod requires parameters; use ImageOperands.minLod(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MakeTexelAvailable")) {
            @compileError("ImageOperands.MakeTexelAvailable requires parameters; use ImageOperands.makeTexelAvailable(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MakeTexelVisible")) {
            @compileError("ImageOperands.MakeTexelVisible requires parameters; use ImageOperands.makeTexelVisible(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NonPrivateTexel")) {
            return .{ .mask = 1024 };
        }
        if (comptime std.mem.eql(u8, name, "VolatileTexel")) {
            return .{ .mask = 2048 };
        }
        if (comptime std.mem.eql(u8, name, "SignExtend")) {
            return .{ .mask = 4096 };
        }
        if (comptime std.mem.eql(u8, name, "ZeroExtend")) {
            return .{ .mask = 8192 };
        }
        if (comptime std.mem.eql(u8, name, "Nontemporal")) {
            return .{ .mask = 16384 };
        }
        if (comptime std.mem.eql(u8, name, "Offsets")) {
            @compileError("ImageOperands.Offsets requires parameters; use ImageOperands.offsets(...) instead");
        }
        @compileError("Unknown ImageOperands enumerant: " ++ name);
    }

    /// Constructs the `Bias` flag.
    pub inline fn bias(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 1 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Lod` flag.
    pub inline fn lod(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 2 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Grad` flag.
    pub inline fn grad(id_ref_value: anytype, id_ref_value_2: anytype) @This() {
        var self: @This() = .{ .mask = 4 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ConstOffset` flag.
    pub inline fn constOffset(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 8 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Offset` flag.
    pub inline fn offset(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 16 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ConstOffsets` flag.
    pub inline fn constOffsets(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 32 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Sample` flag.
    pub inline fn sample(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 64 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MinLod` flag.
    pub inline fn minLod(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 128 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakeTexelAvailable` flag.
    pub inline fn makeTexelAvailable(id_scope_value: anytype) @This() {
        var self: @This() = .{ .mask = 256 };
        self.params[self.param_count] = .{ .id = builders.id(id_scope_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakeTexelVisible` flag.
    pub inline fn makeTexelVisible(id_scope_value: anytype) @This() {
        var self: @This() = .{ .mask = 512 };
        self.params[self.param_count] = .{ .id = builders.id(id_scope_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Offsets` flag.
    pub inline fn offsets(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 65536 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`ImageOperands`].
pub const image_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "Bias", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 2, .name = "Lod", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 4, .name = "Grad", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 8, .name = "ConstOffset", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 16, .name = "Offset", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 32, .name = "ConstOffsets", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 64, .name = "Sample", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 128, .name = "MinLod", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 256, .name = "MakeTexelAvailable", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 512, .name = "MakeTexelVisible", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 1024, .name = "NonPrivateTexel", .parameters = &.{} },
    .{ .mask = 2048, .name = "VolatileTexel", .parameters = &.{} },
    .{ .mask = 4096, .name = "SignExtend", .parameters = &.{} },
    .{ .mask = 8192, .name = "ZeroExtend", .parameters = &.{} },
    .{ .mask = 16384, .name = "Nontemporal", .parameters = &.{} },
    .{ .mask = 65536, .name = "Offsets", .parameters = &.{
        .{ .kind = .id },
    } },
};

/// The SPIR-V `FPFastMathMode` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const FPFastMathMode = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `FPFastMathMode` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "NotNaN")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "NotInf")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "NSZ")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "AllowRecip")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "Fast")) {
            return .{ .mask = 16 };
        }
        if (comptime std.mem.eql(u8, name, "AllowContract")) {
            return .{ .mask = 65536 };
        }
        if (comptime std.mem.eql(u8, name, "AllowReassoc")) {
            return .{ .mask = 131072 };
        }
        if (comptime std.mem.eql(u8, name, "AllowTransform")) {
            return .{ .mask = 262144 };
        }
        @compileError("Unknown FPFastMathMode enumerant: " ++ name);
    }
};

/// Flag metadata for [`FPFastMathMode`].
pub const fp_fast_math_mode_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "NotNaN", .parameters = &.{} },
    .{ .mask = 2, .name = "NotInf", .parameters = &.{} },
    .{ .mask = 4, .name = "NSZ", .parameters = &.{} },
    .{ .mask = 8, .name = "AllowRecip", .parameters = &.{} },
    .{ .mask = 16, .name = "Fast", .parameters = &.{} },
    .{ .mask = 65536, .name = "AllowContract", .parameters = &.{} },
    .{ .mask = 131072, .name = "AllowReassoc", .parameters = &.{} },
    .{ .mask = 262144, .name = "AllowTransform", .parameters = &.{} },
};

/// The SPIR-V `SelectionControl` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const SelectionControl = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `SelectionControl` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Flatten")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "DontFlatten")) {
            return .{ .mask = 2 };
        }
        @compileError("Unknown SelectionControl enumerant: " ++ name);
    }
};

/// Flag metadata for [`SelectionControl`].
pub const selection_control_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "Flatten", .parameters = &.{} },
    .{ .mask = 2, .name = "DontFlatten", .parameters = &.{} },
};

/// The SPIR-V `LoopControl` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const LoopControl = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `LoopControl` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Unroll")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "DontUnroll")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "DependencyInfinite")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "DependencyLength")) {
            @compileError("LoopControl.DependencyLength requires parameters; use LoopControl.dependencyLength(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MinIterations")) {
            @compileError("LoopControl.MinIterations requires parameters; use LoopControl.minIterations(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxIterations")) {
            @compileError("LoopControl.MaxIterations requires parameters; use LoopControl.maxIterations(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "IterationMultiple")) {
            @compileError("LoopControl.IterationMultiple requires parameters; use LoopControl.iterationMultiple(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PeelCount")) {
            @compileError("LoopControl.PeelCount requires parameters; use LoopControl.peelCount(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PartialCount")) {
            @compileError("LoopControl.PartialCount requires parameters; use LoopControl.partialCount(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "InitiationIntervalALTERA")) {
            @compileError("LoopControl.InitiationIntervalALTERA requires parameters; use LoopControl.initiationIntervalALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxConcurrencyALTERA")) {
            @compileError("LoopControl.MaxConcurrencyALTERA requires parameters; use LoopControl.maxConcurrencyALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DependencyArrayALTERA")) {
            @compileError("LoopControl.DependencyArrayALTERA requires parameters; use LoopControl.dependencyArrayALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PipelineEnableALTERA")) {
            @compileError("LoopControl.PipelineEnableALTERA requires parameters; use LoopControl.pipelineEnableALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LoopCoalesceALTERA")) {
            @compileError("LoopControl.LoopCoalesceALTERA requires parameters; use LoopControl.loopCoalesceALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxInterleavingALTERA")) {
            @compileError("LoopControl.MaxInterleavingALTERA requires parameters; use LoopControl.maxInterleavingALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SpeculatedIterationsALTERA")) {
            @compileError("LoopControl.SpeculatedIterationsALTERA requires parameters; use LoopControl.speculatedIterationsALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoFusionALTERA")) {
            return .{ .mask = 8388608 };
        }
        if (comptime std.mem.eql(u8, name, "LoopCountALTERA")) {
            @compileError("LoopControl.LoopCountALTERA requires parameters; use LoopControl.loopCountALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxReinvocationDelayALTERA")) {
            @compileError("LoopControl.MaxReinvocationDelayALTERA requires parameters; use LoopControl.maxReinvocationDelayALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MultipleWaitQueuesQCOM")) {
            @compileError("LoopControl.MultipleWaitQueuesQCOM requires parameters; use LoopControl.multipleWaitQueuesQCOM(...) instead");
        }
        @compileError("Unknown LoopControl enumerant: " ++ name);
    }

    /// Constructs the `DependencyLength` flag.
    pub inline fn dependencyLength(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 8 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MinIterations` flag.
    pub inline fn minIterations(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 16 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxIterations` flag.
    pub inline fn maxIterations(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 32 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `IterationMultiple` flag.
    pub inline fn iterationMultiple(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 64 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PeelCount` flag.
    pub inline fn peelCount(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 128 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PartialCount` flag.
    pub inline fn partialCount(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 256 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `InitiationIntervalALTERA` flag.
    pub inline fn initiationIntervalALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 65536 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxConcurrencyALTERA` flag.
    pub inline fn maxConcurrencyALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 131072 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DependencyArrayALTERA` flag.
    pub inline fn dependencyArrayALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 262144 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PipelineEnableALTERA` flag.
    pub inline fn pipelineEnableALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 524288 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LoopCoalesceALTERA` flag.
    pub inline fn loopCoalesceALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 1048576 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxInterleavingALTERA` flag.
    pub inline fn maxInterleavingALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 2097152 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SpeculatedIterationsALTERA` flag.
    pub inline fn speculatedIterationsALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 4194304 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LoopCountALTERA` flag.
    pub inline fn loopCountALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 16777216 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxReinvocationDelayALTERA` flag.
    pub inline fn maxReinvocationDelayALTERA(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 33554432 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MultipleWaitQueuesQCOM` flag.
    pub inline fn multipleWaitQueuesQCOM(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 268435456 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`LoopControl`].
pub const loop_control_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "Unroll", .parameters = &.{} },
    .{ .mask = 2, .name = "DontUnroll", .parameters = &.{} },
    .{ .mask = 4, .name = "DependencyInfinite", .parameters = &.{} },
    .{ .mask = 8, .name = "DependencyLength", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 16, .name = "MinIterations", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 32, .name = "MaxIterations", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 64, .name = "IterationMultiple", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 128, .name = "PeelCount", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 256, .name = "PartialCount", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 65536, .name = "InitiationIntervalALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 131072, .name = "MaxConcurrencyALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 262144, .name = "DependencyArrayALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 524288, .name = "PipelineEnableALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 1048576, .name = "LoopCoalesceALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 2097152, .name = "MaxInterleavingALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4194304, .name = "SpeculatedIterationsALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 8388608, .name = "NoFusionALTERA", .parameters = &.{} },
    .{ .mask = 16777216, .name = "LoopCountALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 33554432, .name = "MaxReinvocationDelayALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 268435456, .name = "MultipleWaitQueuesQCOM", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
};

/// The SPIR-V `FunctionControl` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const FunctionControl = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `FunctionControl` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Inline")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "DontInline")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "Pure")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "Const")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "OptNoneEXT")) {
            return .{ .mask = 65536 };
        }
        @compileError("Unknown FunctionControl enumerant: " ++ name);
    }
};

/// Flag metadata for [`FunctionControl`].
pub const function_control_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "Inline", .parameters = &.{} },
    .{ .mask = 2, .name = "DontInline", .parameters = &.{} },
    .{ .mask = 4, .name = "Pure", .parameters = &.{} },
    .{ .mask = 8, .name = "Const", .parameters = &.{} },
    .{ .mask = 65536, .name = "OptNoneEXT", .parameters = &.{} },
};

/// The SPIR-V `MemorySemantics` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const MemorySemantics = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `MemorySemantics` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "Relaxed")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Acquire")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "Release")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "AcquireRelease")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "SequentiallyConsistent")) {
            return .{ .mask = 16 };
        }
        if (comptime std.mem.eql(u8, name, "UniformMemory")) {
            return .{ .mask = 64 };
        }
        if (comptime std.mem.eql(u8, name, "SubgroupMemory")) {
            return .{ .mask = 128 };
        }
        if (comptime std.mem.eql(u8, name, "WorkgroupMemory")) {
            return .{ .mask = 256 };
        }
        if (comptime std.mem.eql(u8, name, "CrossWorkgroupMemory")) {
            return .{ .mask = 512 };
        }
        if (comptime std.mem.eql(u8, name, "AtomicCounterMemory")) {
            return .{ .mask = 1024 };
        }
        if (comptime std.mem.eql(u8, name, "ImageMemory")) {
            return .{ .mask = 2048 };
        }
        if (comptime std.mem.eql(u8, name, "OutputMemory")) {
            return .{ .mask = 4096 };
        }
        if (comptime std.mem.eql(u8, name, "MakeAvailable")) {
            return .{ .mask = 8192 };
        }
        if (comptime std.mem.eql(u8, name, "MakeVisible")) {
            return .{ .mask = 16384 };
        }
        if (comptime std.mem.eql(u8, name, "Volatile")) {
            return .{ .mask = 32768 };
        }
        @compileError("Unknown MemorySemantics enumerant: " ++ name);
    }
};

/// Flag metadata for [`MemorySemantics`].
pub const memory_semantics_flags = [_]BitFlag{
    .{ .mask = 0, .name = "Relaxed", .parameters = &.{} },
    .{ .mask = 2, .name = "Acquire", .parameters = &.{} },
    .{ .mask = 4, .name = "Release", .parameters = &.{} },
    .{ .mask = 8, .name = "AcquireRelease", .parameters = &.{} },
    .{ .mask = 16, .name = "SequentiallyConsistent", .parameters = &.{} },
    .{ .mask = 64, .name = "UniformMemory", .parameters = &.{} },
    .{ .mask = 128, .name = "SubgroupMemory", .parameters = &.{} },
    .{ .mask = 256, .name = "WorkgroupMemory", .parameters = &.{} },
    .{ .mask = 512, .name = "CrossWorkgroupMemory", .parameters = &.{} },
    .{ .mask = 1024, .name = "AtomicCounterMemory", .parameters = &.{} },
    .{ .mask = 2048, .name = "ImageMemory", .parameters = &.{} },
    .{ .mask = 4096, .name = "OutputMemory", .parameters = &.{} },
    .{ .mask = 8192, .name = "MakeAvailable", .parameters = &.{} },
    .{ .mask = 16384, .name = "MakeVisible", .parameters = &.{} },
    .{ .mask = 32768, .name = "Volatile", .parameters = &.{} },
};

/// The SPIR-V `MemoryAccess` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const MemoryAccess = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `MemoryAccess` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "Volatile")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "Aligned")) {
            @compileError("MemoryAccess.Aligned requires parameters; use MemoryAccess.aligned(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Nontemporal")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "MakePointerAvailable")) {
            @compileError("MemoryAccess.MakePointerAvailable requires parameters; use MemoryAccess.makePointerAvailable(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MakePointerVisible")) {
            @compileError("MemoryAccess.MakePointerVisible requires parameters; use MemoryAccess.makePointerVisible(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NonPrivatePointer")) {
            return .{ .mask = 32 };
        }
        if (comptime std.mem.eql(u8, name, "AliasScopeINTELMask")) {
            @compileError("MemoryAccess.AliasScopeINTELMask requires parameters; use MemoryAccess.aliasScopeINTELMask(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoAliasINTELMask")) {
            @compileError("MemoryAccess.NoAliasINTELMask requires parameters; use MemoryAccess.noAliasINTELMask(...) instead");
        }
        @compileError("Unknown MemoryAccess enumerant: " ++ name);
    }

    /// Constructs the `Aligned` flag.
    pub inline fn aligned(literal_integer_value: u32) @This() {
        var self: @This() = .{ .mask = 2 };
        self.params[self.param_count] = .{ .literal = @intCast(literal_integer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakePointerAvailable` flag.
    pub inline fn makePointerAvailable(id_scope_value: anytype) @This() {
        var self: @This() = .{ .mask = 8 };
        self.params[self.param_count] = .{ .id = builders.id(id_scope_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakePointerVisible` flag.
    pub inline fn makePointerVisible(id_scope_value: anytype) @This() {
        var self: @This() = .{ .mask = 16 };
        self.params[self.param_count] = .{ .id = builders.id(id_scope_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `AliasScopeINTELMask` flag.
    pub inline fn aliasScopeINTELMask(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 65536 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NoAliasINTELMask` flag.
    pub inline fn noAliasINTELMask(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 131072 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`MemoryAccess`].
pub const memory_access_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "Volatile", .parameters = &.{} },
    .{ .mask = 2, .name = "Aligned", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4, .name = "Nontemporal", .parameters = &.{} },
    .{ .mask = 8, .name = "MakePointerAvailable", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 16, .name = "MakePointerVisible", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 32, .name = "NonPrivatePointer", .parameters = &.{} },
    .{ .mask = 65536, .name = "AliasScopeINTELMask", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 131072, .name = "NoAliasINTELMask", .parameters = &.{
        .{ .kind = .id },
    } },
};

/// The SPIR-V `KernelProfilingInfo` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const KernelProfilingInfo = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `KernelProfilingInfo` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "CmdExecTime")) {
            return .{ .mask = 1 };
        }
        @compileError("Unknown KernelProfilingInfo enumerant: " ++ name);
    }
};

/// Flag metadata for [`KernelProfilingInfo`].
pub const kernel_profiling_info_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "CmdExecTime", .parameters = &.{} },
};

/// The SPIR-V `RayFlags` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const RayFlags = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `RayFlags` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "NoneKHR")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "OpaqueKHR")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "NoOpaqueKHR")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "TerminateOnFirstHitKHR")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "SkipClosestHitShaderKHR")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "CullBackFacingTrianglesKHR")) {
            return .{ .mask = 16 };
        }
        if (comptime std.mem.eql(u8, name, "CullFrontFacingTrianglesKHR")) {
            return .{ .mask = 32 };
        }
        if (comptime std.mem.eql(u8, name, "CullOpaqueKHR")) {
            return .{ .mask = 64 };
        }
        if (comptime std.mem.eql(u8, name, "CullNoOpaqueKHR")) {
            return .{ .mask = 128 };
        }
        if (comptime std.mem.eql(u8, name, "SkipTrianglesKHR")) {
            return .{ .mask = 256 };
        }
        if (comptime std.mem.eql(u8, name, "SkipAABBsKHR")) {
            return .{ .mask = 512 };
        }
        if (comptime std.mem.eql(u8, name, "ForceOpacityMicromap2StateKHR")) {
            return .{ .mask = 1024 };
        }
        @compileError("Unknown RayFlags enumerant: " ++ name);
    }
};

/// Flag metadata for [`RayFlags`].
pub const ray_flags_flags = [_]BitFlag{
    .{ .mask = 0, .name = "NoneKHR", .parameters = &.{} },
    .{ .mask = 1, .name = "OpaqueKHR", .parameters = &.{} },
    .{ .mask = 2, .name = "NoOpaqueKHR", .parameters = &.{} },
    .{ .mask = 4, .name = "TerminateOnFirstHitKHR", .parameters = &.{} },
    .{ .mask = 8, .name = "SkipClosestHitShaderKHR", .parameters = &.{} },
    .{ .mask = 16, .name = "CullBackFacingTrianglesKHR", .parameters = &.{} },
    .{ .mask = 32, .name = "CullFrontFacingTrianglesKHR", .parameters = &.{} },
    .{ .mask = 64, .name = "CullOpaqueKHR", .parameters = &.{} },
    .{ .mask = 128, .name = "CullNoOpaqueKHR", .parameters = &.{} },
    .{ .mask = 256, .name = "SkipTrianglesKHR", .parameters = &.{} },
    .{ .mask = 512, .name = "SkipAABBsKHR", .parameters = &.{} },
    .{ .mask = 1024, .name = "ForceOpacityMicromap2StateKHR", .parameters = &.{} },
};

/// The SPIR-V `FragmentShadingRate` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const FragmentShadingRate = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `FragmentShadingRate` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "Vertical2Pixels")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "Vertical4Pixels")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "Horizontal2Pixels")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "Horizontal4Pixels")) {
            return .{ .mask = 8 };
        }
        @compileError("Unknown FragmentShadingRate enumerant: " ++ name);
    }
};

/// Flag metadata for [`FragmentShadingRate`].
pub const fragment_shading_rate_flags = [_]BitFlag{
    .{ .mask = 1, .name = "Vertical2Pixels", .parameters = &.{} },
    .{ .mask = 2, .name = "Vertical4Pixels", .parameters = &.{} },
    .{ .mask = 4, .name = "Horizontal2Pixels", .parameters = &.{} },
    .{ .mask = 8, .name = "Horizontal4Pixels", .parameters = &.{} },
};

/// The SPIR-V `RawAccessChainOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const RawAccessChainOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `RawAccessChainOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "RobustnessPerComponentNV")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "RobustnessPerElementNV")) {
            return .{ .mask = 2 };
        }
        @compileError("Unknown RawAccessChainOperands enumerant: " ++ name);
    }
};

/// Flag metadata for [`RawAccessChainOperands`].
pub const raw_access_chain_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "RobustnessPerComponentNV", .parameters = &.{} },
    .{ .mask = 2, .name = "RobustnessPerElementNV", .parameters = &.{} },
};

/// The SPIR-V `SourceLanguage` enumerant type.
pub const SourceLanguage = enum(u32) {
    Unknown = 0,
    ESSL = 1,
    GLSL = 2,
    OpenCL_C = 3,
    OpenCL_CPP = 4,
    HLSL = 5,
    CPP_for_OpenCL = 6,
    SYCL = 7,
    HERO_C = 8,
    NZSL = 9,
    WGSL = 10,
    Slang = 11,
    Zig = 12,
    Rust = 13,
    Pred = 14,
    ApilaJai = 15,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `ExecutionModel` enumerant type.
pub const ExecutionModel = enum(u32) {
    Vertex = 0,
    TessellationControl = 1,
    TessellationEvaluation = 2,
    Geometry = 3,
    Fragment = 4,
    GLCompute = 5,
    Kernel = 6,
    TaskNV = 5267,
    MeshNV = 5268,
    RayGenerationKHR = 5313,
    IntersectionKHR = 5314,
    AnyHitKHR = 5315,
    ClosestHitKHR = 5316,
    MissKHR = 5317,
    CallableKHR = 5318,
    TaskEXT = 5364,
    MeshEXT = 5365,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        5267,
        5268,
        5313,
        5314,
        5315,
        5316,
        5317,
        5318,
        5364,
        5365,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `AddressingModel` enumerant type.
pub const AddressingModel = enum(u32) {
    Logical = 0,
    Physical32 = 1,
    Physical64 = 2,
    PhysicalStorageBuffer64 = 5348,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        5348,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `MemoryModel` enumerant type.
pub const MemoryModel = enum(u32) {
    Simple = 0,
    GLSL450 = 1,
    OpenCL = 2,
    Vulkan = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The raw SPIR-V `ExecutionMode` enumerants.
pub const ExecutionModeKind = enum(u32) {
    Invocations = 0,
    SpacingEqual = 1,
    SpacingFractionalEven = 2,
    SpacingFractionalOdd = 3,
    VertexOrderCw = 4,
    VertexOrderCcw = 5,
    PixelCenterInteger = 6,
    OriginUpperLeft = 7,
    OriginLowerLeft = 8,
    EarlyFragmentTests = 9,
    PointMode = 10,
    Xfb = 11,
    DepthReplacing = 12,
    DepthGreater = 14,
    DepthLess = 15,
    DepthUnchanged = 16,
    LocalSize = 17,
    LocalSizeHint = 18,
    InputPoints = 19,
    InputLines = 20,
    InputLinesAdjacency = 21,
    Triangles = 22,
    InputTrianglesAdjacency = 23,
    Quads = 24,
    Isolines = 25,
    OutputVertices = 26,
    OutputPoints = 27,
    OutputLineStrip = 28,
    OutputTriangleStrip = 29,
    VecTypeHint = 30,
    ContractionOff = 31,
    Initializer = 33,
    Finalizer = 34,
    SubgroupSize = 35,
    SubgroupsPerWorkgroup = 36,
    SubgroupsPerWorkgroupId = 37,
    LocalSizeId = 38,
    LocalSizeHintId = 39,
    NonCoherentColorAttachmentReadEXT = 4169,
    NonCoherentDepthAttachmentReadEXT = 4170,
    NonCoherentStencilAttachmentReadEXT = 4171,
    SubgroupUniformControlFlowKHR = 4421,
    PostDepthCoverage = 4446,
    DenormPreserve = 4459,
    DenormFlushToZero = 4460,
    SignedZeroInfNanPreserve = 4461,
    RoundingModeRTE = 4462,
    RoundingModeRTZ = 4463,
    NonCoherentTileAttachmentReadQCOM = 4489,
    TileShadingRateQCOM = 4490,
    SubgroupSizeHalfQCOM = 4507,
    SubgroupSizeFullQCOM = 4508,
    EarlyAndLateFragmentTestsAMD = 5017,
    StencilRefReplacingEXT = 5027,
    CoalescingAMDX = 5069,
    IsApiEntryAMDX = 5070,
    MaxNodeRecursionAMDX = 5071,
    StaticNumWorkgroupsAMDX = 5072,
    ShaderIndexAMDX = 5073,
    MaxNumWorkgroupsAMDX = 5077,
    StencilRefUnchangedFrontAMD = 5079,
    StencilRefGreaterFrontAMD = 5080,
    StencilRefLessFrontAMD = 5081,
    StencilRefUnchangedBackAMD = 5082,
    StencilRefGreaterBackAMD = 5083,
    StencilRefLessBackAMD = 5084,
    QuadDerivativesKHR = 5088,
    RequireFullQuadsKHR = 5089,
    SharesInputWithAMDX = 5102,
    ArithmeticPoisonKHR = 5157,
    OutputLinesEXT = 5269,
    OutputPrimitivesEXT = 5270,
    DerivativeGroupQuadsKHR = 5289,
    DerivativeGroupLinearKHR = 5290,
    OutputTrianglesEXT = 5298,
    PixelInterlockOrderedEXT = 5366,
    PixelInterlockUnorderedEXT = 5367,
    SampleInterlockOrderedEXT = 5368,
    SampleInterlockUnorderedEXT = 5369,
    ShadingRateInterlockOrderedEXT = 5370,
    ShadingRateInterlockUnorderedEXT = 5371,
    Shader64BitIndexingEXT = 5427,
    SharedLocalMemorySizeINTEL = 5618,
    RoundingModeRTPINTEL = 5620,
    RoundingModeRTNINTEL = 5621,
    FloatingPointModeALTINTEL = 5622,
    FloatingPointModeIEEEINTEL = 5623,
    MaxWorkgroupSizeINTEL = 5893,
    MaxWorkDimINTEL = 5894,
    NoGlobalOffsetINTEL = 5895,
    NumSIMDWorkitemsINTEL = 5896,
    SchedulerTargetFmaxMhzINTEL = 5903,
    MaximallyReconvergesKHR = 6023,
    FPFastMathDefault = 6028,
    OpacityMicromapIdKHR = 6031,
    StreamingInterfaceINTEL = 6154,
    RegisterMapInterfaceINTEL = 6160,
    NamedBarrierCountINTEL = 6417,
    MaximumRegistersINTEL = 6461,
    MaximumRegistersIdINTEL = 6462,
    NamedMaximumRegistersINTEL = 6463,

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        return switch (value) {
            0 => .Invocations,
            1 => .SpacingEqual,
            2 => .SpacingFractionalEven,
            3 => .SpacingFractionalOdd,
            4 => .VertexOrderCw,
            5 => .VertexOrderCcw,
            6 => .PixelCenterInteger,
            7 => .OriginUpperLeft,
            8 => .OriginLowerLeft,
            9 => .EarlyFragmentTests,
            10 => .PointMode,
            11 => .Xfb,
            12 => .DepthReplacing,
            14 => .DepthGreater,
            15 => .DepthLess,
            16 => .DepthUnchanged,
            17 => .LocalSize,
            18 => .LocalSizeHint,
            19 => .InputPoints,
            20 => .InputLines,
            21 => .InputLinesAdjacency,
            22 => .Triangles,
            23 => .InputTrianglesAdjacency,
            24 => .Quads,
            25 => .Isolines,
            26 => .OutputVertices,
            27 => .OutputPoints,
            28 => .OutputLineStrip,
            29 => .OutputTriangleStrip,
            30 => .VecTypeHint,
            31 => .ContractionOff,
            33 => .Initializer,
            34 => .Finalizer,
            35 => .SubgroupSize,
            36 => .SubgroupsPerWorkgroup,
            37 => .SubgroupsPerWorkgroupId,
            38 => .LocalSizeId,
            39 => .LocalSizeHintId,
            4169 => .NonCoherentColorAttachmentReadEXT,
            4170 => .NonCoherentDepthAttachmentReadEXT,
            4171 => .NonCoherentStencilAttachmentReadEXT,
            4421 => .SubgroupUniformControlFlowKHR,
            4446 => .PostDepthCoverage,
            4459 => .DenormPreserve,
            4460 => .DenormFlushToZero,
            4461 => .SignedZeroInfNanPreserve,
            4462 => .RoundingModeRTE,
            4463 => .RoundingModeRTZ,
            4489 => .NonCoherentTileAttachmentReadQCOM,
            4490 => .TileShadingRateQCOM,
            4507 => .SubgroupSizeHalfQCOM,
            4508 => .SubgroupSizeFullQCOM,
            5017 => .EarlyAndLateFragmentTestsAMD,
            5027 => .StencilRefReplacingEXT,
            5069 => .CoalescingAMDX,
            5070 => .IsApiEntryAMDX,
            5071 => .MaxNodeRecursionAMDX,
            5072 => .StaticNumWorkgroupsAMDX,
            5073 => .ShaderIndexAMDX,
            5077 => .MaxNumWorkgroupsAMDX,
            5079 => .StencilRefUnchangedFrontAMD,
            5080 => .StencilRefGreaterFrontAMD,
            5081 => .StencilRefLessFrontAMD,
            5082 => .StencilRefUnchangedBackAMD,
            5083 => .StencilRefGreaterBackAMD,
            5084 => .StencilRefLessBackAMD,
            5088 => .QuadDerivativesKHR,
            5089 => .RequireFullQuadsKHR,
            5102 => .SharesInputWithAMDX,
            5157 => .ArithmeticPoisonKHR,
            5269 => .OutputLinesEXT,
            5270 => .OutputPrimitivesEXT,
            5289 => .DerivativeGroupQuadsKHR,
            5290 => .DerivativeGroupLinearKHR,
            5298 => .OutputTrianglesEXT,
            5366 => .PixelInterlockOrderedEXT,
            5367 => .PixelInterlockUnorderedEXT,
            5368 => .SampleInterlockOrderedEXT,
            5369 => .SampleInterlockUnorderedEXT,
            5370 => .ShadingRateInterlockOrderedEXT,
            5371 => .ShadingRateInterlockUnorderedEXT,
            5427 => .Shader64BitIndexingEXT,
            5618 => .SharedLocalMemorySizeINTEL,
            5620 => .RoundingModeRTPINTEL,
            5621 => .RoundingModeRTNINTEL,
            5622 => .FloatingPointModeALTINTEL,
            5623 => .FloatingPointModeIEEEINTEL,
            5893 => .MaxWorkgroupSizeINTEL,
            5894 => .MaxWorkDimINTEL,
            5895 => .NoGlobalOffsetINTEL,
            5896 => .NumSIMDWorkitemsINTEL,
            5903 => .SchedulerTargetFmaxMhzINTEL,
            6023 => .MaximallyReconvergesKHR,
            6028 => .FPFastMathDefault,
            6031 => .OpacityMicromapIdKHR,
            6154 => .StreamingInterfaceINTEL,
            6160 => .RegisterMapInterfaceINTEL,
            6417 => .NamedBarrierCountINTEL,
            6461 => .MaximumRegistersINTEL,
            6462 => .MaximumRegistersIdINTEL,
            6463 => .NamedMaximumRegistersINTEL,
            else => null,
        };
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};
/// A SPIR-V `ExecutionMode` operand including the parameters required by its enumerant.
pub const ExecutionMode = struct {
    /// The raw enumerant.
    value: ExecutionModeKind,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the enumerant, in specification order.
    params: [max_value_params]types.BitParam = undefined,

    /// Builds a value from a raw enumerant and a parameter list.
    pub inline fn fromRaw(value: ExecutionModeKind, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .value = value, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, or a value of this type
    /// into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .value = @fromBackingInt(@intCast(@backingInt(value))) },
            else => @compileError("Expected a `ExecutionMode` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "Invocations")) {
            @compileError("ExecutionMode.Invocations requires parameters; use ExecutionMode.invocations(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SpacingEqual")) {
            return .{ .value = .SpacingEqual };
        }
        if (comptime std.mem.eql(u8, name, "SpacingFractionalEven")) {
            return .{ .value = .SpacingFractionalEven };
        }
        if (comptime std.mem.eql(u8, name, "SpacingFractionalOdd")) {
            return .{ .value = .SpacingFractionalOdd };
        }
        if (comptime std.mem.eql(u8, name, "VertexOrderCw")) {
            return .{ .value = .VertexOrderCw };
        }
        if (comptime std.mem.eql(u8, name, "VertexOrderCcw")) {
            return .{ .value = .VertexOrderCcw };
        }
        if (comptime std.mem.eql(u8, name, "PixelCenterInteger")) {
            return .{ .value = .PixelCenterInteger };
        }
        if (comptime std.mem.eql(u8, name, "OriginUpperLeft")) {
            return .{ .value = .OriginUpperLeft };
        }
        if (comptime std.mem.eql(u8, name, "OriginLowerLeft")) {
            return .{ .value = .OriginLowerLeft };
        }
        if (comptime std.mem.eql(u8, name, "EarlyFragmentTests")) {
            return .{ .value = .EarlyFragmentTests };
        }
        if (comptime std.mem.eql(u8, name, "PointMode")) {
            return .{ .value = .PointMode };
        }
        if (comptime std.mem.eql(u8, name, "Xfb")) {
            return .{ .value = .Xfb };
        }
        if (comptime std.mem.eql(u8, name, "DepthReplacing")) {
            return .{ .value = .DepthReplacing };
        }
        if (comptime std.mem.eql(u8, name, "DepthGreater")) {
            return .{ .value = .DepthGreater };
        }
        if (comptime std.mem.eql(u8, name, "DepthLess")) {
            return .{ .value = .DepthLess };
        }
        if (comptime std.mem.eql(u8, name, "DepthUnchanged")) {
            return .{ .value = .DepthUnchanged };
        }
        if (comptime std.mem.eql(u8, name, "LocalSize")) {
            @compileError("ExecutionMode.LocalSize requires parameters; use ExecutionMode.localSize(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LocalSizeHint")) {
            @compileError("ExecutionMode.LocalSizeHint requires parameters; use ExecutionMode.localSizeHint(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "InputPoints")) {
            return .{ .value = .InputPoints };
        }
        if (comptime std.mem.eql(u8, name, "InputLines")) {
            return .{ .value = .InputLines };
        }
        if (comptime std.mem.eql(u8, name, "InputLinesAdjacency")) {
            return .{ .value = .InputLinesAdjacency };
        }
        if (comptime std.mem.eql(u8, name, "Triangles")) {
            return .{ .value = .Triangles };
        }
        if (comptime std.mem.eql(u8, name, "InputTrianglesAdjacency")) {
            return .{ .value = .InputTrianglesAdjacency };
        }
        if (comptime std.mem.eql(u8, name, "Quads")) {
            return .{ .value = .Quads };
        }
        if (comptime std.mem.eql(u8, name, "Isolines")) {
            return .{ .value = .Isolines };
        }
        if (comptime std.mem.eql(u8, name, "OutputVertices")) {
            @compileError("ExecutionMode.OutputVertices requires parameters; use ExecutionMode.outputVertices(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "OutputPoints")) {
            return .{ .value = .OutputPoints };
        }
        if (comptime std.mem.eql(u8, name, "OutputLineStrip")) {
            return .{ .value = .OutputLineStrip };
        }
        if (comptime std.mem.eql(u8, name, "OutputTriangleStrip")) {
            return .{ .value = .OutputTriangleStrip };
        }
        if (comptime std.mem.eql(u8, name, "VecTypeHint")) {
            @compileError("ExecutionMode.VecTypeHint requires parameters; use ExecutionMode.vecTypeHint(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ContractionOff")) {
            return .{ .value = .ContractionOff };
        }
        if (comptime std.mem.eql(u8, name, "Initializer")) {
            return .{ .value = .Initializer };
        }
        if (comptime std.mem.eql(u8, name, "Finalizer")) {
            return .{ .value = .Finalizer };
        }
        if (comptime std.mem.eql(u8, name, "SubgroupSize")) {
            @compileError("ExecutionMode.SubgroupSize requires parameters; use ExecutionMode.subgroupSize(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SubgroupsPerWorkgroup")) {
            @compileError("ExecutionMode.SubgroupsPerWorkgroup requires parameters; use ExecutionMode.subgroupsPerWorkgroup(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SubgroupsPerWorkgroupId")) {
            @compileError("ExecutionMode.SubgroupsPerWorkgroupId requires parameters; use ExecutionMode.subgroupsPerWorkgroupId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LocalSizeId")) {
            @compileError("ExecutionMode.LocalSizeId requires parameters; use ExecutionMode.localSizeId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LocalSizeHintId")) {
            @compileError("ExecutionMode.LocalSizeHintId requires parameters; use ExecutionMode.localSizeHintId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NonCoherentColorAttachmentReadEXT")) {
            return .{ .value = .NonCoherentColorAttachmentReadEXT };
        }
        if (comptime std.mem.eql(u8, name, "NonCoherentDepthAttachmentReadEXT")) {
            return .{ .value = .NonCoherentDepthAttachmentReadEXT };
        }
        if (comptime std.mem.eql(u8, name, "NonCoherentStencilAttachmentReadEXT")) {
            return .{ .value = .NonCoherentStencilAttachmentReadEXT };
        }
        if (comptime std.mem.eql(u8, name, "SubgroupUniformControlFlowKHR")) {
            return .{ .value = .SubgroupUniformControlFlowKHR };
        }
        if (comptime std.mem.eql(u8, name, "PostDepthCoverage")) {
            return .{ .value = .PostDepthCoverage };
        }
        if (comptime std.mem.eql(u8, name, "DenormPreserve")) {
            @compileError("ExecutionMode.DenormPreserve requires parameters; use ExecutionMode.denormPreserve(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DenormFlushToZero")) {
            @compileError("ExecutionMode.DenormFlushToZero requires parameters; use ExecutionMode.denormFlushToZero(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SignedZeroInfNanPreserve")) {
            @compileError("ExecutionMode.SignedZeroInfNanPreserve requires parameters; use ExecutionMode.signedZeroInfNanPreserve(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RoundingModeRTE")) {
            @compileError("ExecutionMode.RoundingModeRTE requires parameters; use ExecutionMode.roundingModeRTE(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RoundingModeRTZ")) {
            @compileError("ExecutionMode.RoundingModeRTZ requires parameters; use ExecutionMode.roundingModeRTZ(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NonCoherentTileAttachmentReadQCOM")) {
            return .{ .value = .NonCoherentTileAttachmentReadQCOM };
        }
        if (comptime std.mem.eql(u8, name, "TileShadingRateQCOM")) {
            @compileError("ExecutionMode.TileShadingRateQCOM requires parameters; use ExecutionMode.tileShadingRateQCOM(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SubgroupSizeHalfQCOM")) {
            return .{ .value = .SubgroupSizeHalfQCOM };
        }
        if (comptime std.mem.eql(u8, name, "SubgroupSizeFullQCOM")) {
            return .{ .value = .SubgroupSizeFullQCOM };
        }
        if (comptime std.mem.eql(u8, name, "EarlyAndLateFragmentTestsAMD")) {
            return .{ .value = .EarlyAndLateFragmentTestsAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefReplacingEXT")) {
            return .{ .value = .StencilRefReplacingEXT };
        }
        if (comptime std.mem.eql(u8, name, "CoalescingAMDX")) {
            return .{ .value = .CoalescingAMDX };
        }
        if (comptime std.mem.eql(u8, name, "IsApiEntryAMDX")) {
            @compileError("ExecutionMode.IsApiEntryAMDX requires parameters; use ExecutionMode.isApiEntryAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxNodeRecursionAMDX")) {
            @compileError("ExecutionMode.MaxNodeRecursionAMDX requires parameters; use ExecutionMode.maxNodeRecursionAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StaticNumWorkgroupsAMDX")) {
            @compileError("ExecutionMode.StaticNumWorkgroupsAMDX requires parameters; use ExecutionMode.staticNumWorkgroupsAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ShaderIndexAMDX")) {
            @compileError("ExecutionMode.ShaderIndexAMDX requires parameters; use ExecutionMode.shaderIndexAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxNumWorkgroupsAMDX")) {
            @compileError("ExecutionMode.MaxNumWorkgroupsAMDX requires parameters; use ExecutionMode.maxNumWorkgroupsAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StencilRefUnchangedFrontAMD")) {
            return .{ .value = .StencilRefUnchangedFrontAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefGreaterFrontAMD")) {
            return .{ .value = .StencilRefGreaterFrontAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefLessFrontAMD")) {
            return .{ .value = .StencilRefLessFrontAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefUnchangedBackAMD")) {
            return .{ .value = .StencilRefUnchangedBackAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefGreaterBackAMD")) {
            return .{ .value = .StencilRefGreaterBackAMD };
        }
        if (comptime std.mem.eql(u8, name, "StencilRefLessBackAMD")) {
            return .{ .value = .StencilRefLessBackAMD };
        }
        if (comptime std.mem.eql(u8, name, "QuadDerivativesKHR")) {
            return .{ .value = .QuadDerivativesKHR };
        }
        if (comptime std.mem.eql(u8, name, "RequireFullQuadsKHR")) {
            return .{ .value = .RequireFullQuadsKHR };
        }
        if (comptime std.mem.eql(u8, name, "SharesInputWithAMDX")) {
            @compileError("ExecutionMode.SharesInputWithAMDX requires parameters; use ExecutionMode.sharesInputWithAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ArithmeticPoisonKHR")) {
            return .{ .value = .ArithmeticPoisonKHR };
        }
        if (comptime std.mem.eql(u8, name, "OutputLinesEXT")) {
            return .{ .value = .OutputLinesEXT };
        }
        if (comptime std.mem.eql(u8, name, "OutputPrimitivesEXT")) {
            @compileError("ExecutionMode.OutputPrimitivesEXT requires parameters; use ExecutionMode.outputPrimitivesEXT(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DerivativeGroupQuadsKHR")) {
            return .{ .value = .DerivativeGroupQuadsKHR };
        }
        if (comptime std.mem.eql(u8, name, "DerivativeGroupLinearKHR")) {
            return .{ .value = .DerivativeGroupLinearKHR };
        }
        if (comptime std.mem.eql(u8, name, "OutputTrianglesEXT")) {
            return .{ .value = .OutputTrianglesEXT };
        }
        if (comptime std.mem.eql(u8, name, "PixelInterlockOrderedEXT")) {
            return .{ .value = .PixelInterlockOrderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "PixelInterlockUnorderedEXT")) {
            return .{ .value = .PixelInterlockUnorderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "SampleInterlockOrderedEXT")) {
            return .{ .value = .SampleInterlockOrderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "SampleInterlockUnorderedEXT")) {
            return .{ .value = .SampleInterlockUnorderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "ShadingRateInterlockOrderedEXT")) {
            return .{ .value = .ShadingRateInterlockOrderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "ShadingRateInterlockUnorderedEXT")) {
            return .{ .value = .ShadingRateInterlockUnorderedEXT };
        }
        if (comptime std.mem.eql(u8, name, "Shader64BitIndexingEXT")) {
            return .{ .value = .Shader64BitIndexingEXT };
        }
        if (comptime std.mem.eql(u8, name, "SharedLocalMemorySizeINTEL")) {
            @compileError("ExecutionMode.SharedLocalMemorySizeINTEL requires parameters; use ExecutionMode.sharedLocalMemorySizeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RoundingModeRTPINTEL")) {
            @compileError("ExecutionMode.RoundingModeRTPINTEL requires parameters; use ExecutionMode.roundingModeRTPINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RoundingModeRTNINTEL")) {
            @compileError("ExecutionMode.RoundingModeRTNINTEL requires parameters; use ExecutionMode.roundingModeRTNINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FloatingPointModeALTINTEL")) {
            @compileError("ExecutionMode.FloatingPointModeALTINTEL requires parameters; use ExecutionMode.floatingPointModeALTINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FloatingPointModeIEEEINTEL")) {
            @compileError("ExecutionMode.FloatingPointModeIEEEINTEL requires parameters; use ExecutionMode.floatingPointModeIEEEINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxWorkgroupSizeINTEL")) {
            @compileError("ExecutionMode.MaxWorkgroupSizeINTEL requires parameters; use ExecutionMode.maxWorkgroupSizeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxWorkDimINTEL")) {
            @compileError("ExecutionMode.MaxWorkDimINTEL requires parameters; use ExecutionMode.maxWorkDimINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoGlobalOffsetINTEL")) {
            return .{ .value = .NoGlobalOffsetINTEL };
        }
        if (comptime std.mem.eql(u8, name, "NumSIMDWorkitemsINTEL")) {
            @compileError("ExecutionMode.NumSIMDWorkitemsINTEL requires parameters; use ExecutionMode.numSIMDWorkitemsINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SchedulerTargetFmaxMhzINTEL")) {
            @compileError("ExecutionMode.SchedulerTargetFmaxMhzINTEL requires parameters; use ExecutionMode.schedulerTargetFmaxMhzINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaximallyReconvergesKHR")) {
            return .{ .value = .MaximallyReconvergesKHR };
        }
        if (comptime std.mem.eql(u8, name, "FPFastMathDefault")) {
            @compileError("ExecutionMode.FPFastMathDefault requires parameters; use ExecutionMode.fpfastMathDefault(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "OpacityMicromapIdKHR")) {
            @compileError("ExecutionMode.OpacityMicromapIdKHR requires parameters; use ExecutionMode.opacityMicromapIdKHR(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StreamingInterfaceINTEL")) {
            @compileError("ExecutionMode.StreamingInterfaceINTEL requires parameters; use ExecutionMode.streamingInterfaceINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RegisterMapInterfaceINTEL")) {
            @compileError("ExecutionMode.RegisterMapInterfaceINTEL requires parameters; use ExecutionMode.registerMapInterfaceINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NamedBarrierCountINTEL")) {
            @compileError("ExecutionMode.NamedBarrierCountINTEL requires parameters; use ExecutionMode.namedBarrierCountINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaximumRegistersINTEL")) {
            @compileError("ExecutionMode.MaximumRegistersINTEL requires parameters; use ExecutionMode.maximumRegistersINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaximumRegistersIdINTEL")) {
            @compileError("ExecutionMode.MaximumRegistersIdINTEL requires parameters; use ExecutionMode.maximumRegistersIdINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NamedMaximumRegistersINTEL")) {
            @compileError("ExecutionMode.NamedMaximumRegistersINTEL requires parameters; use ExecutionMode.namedMaximumRegistersINTEL(...) instead");
        }
        @compileError("Unknown ExecutionMode enumerant: " ++ name);
    }

    /// Constructs the `Invocations` enumerant.
    pub inline fn invocations(number_of_invocation_invocations_value: u32) @This() {
        var self: @This() = .{ .value = .Invocations };
        self.params[self.param_count] = .{ .literal = @intCast(number_of_invocation_invocations_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LocalSize` enumerant.
    pub inline fn localSize(x_size_value: u32, y_size_value_2: u32, z_size_value_3: u32) @This() {
        var self: @This() = .{ .value = .LocalSize };
        self.params[self.param_count] = .{ .literal = @intCast(x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LocalSizeHint` enumerant.
    pub inline fn localSizeHint(x_size_value: u32, y_size_value_2: u32, z_size_value_3: u32) @This() {
        var self: @This() = .{ .value = .LocalSizeHint };
        self.params[self.param_count] = .{ .literal = @intCast(x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `OutputVertices` enumerant.
    pub inline fn outputVertices(vertex_count_value: u32) @This() {
        var self: @This() = .{ .value = .OutputVertices };
        self.params[self.param_count] = .{ .literal = @intCast(vertex_count_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `VecTypeHint` enumerant.
    pub inline fn vecTypeHint(vector_type_value: u32) @This() {
        var self: @This() = .{ .value = .VecTypeHint };
        self.params[self.param_count] = .{ .literal = @intCast(vector_type_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SubgroupSize` enumerant.
    pub inline fn subgroupSize(subgroup_size_value: u32) @This() {
        var self: @This() = .{ .value = .SubgroupSize };
        self.params[self.param_count] = .{ .literal = @intCast(subgroup_size_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SubgroupsPerWorkgroup` enumerant.
    pub inline fn subgroupsPerWorkgroup(subgroups_per_workgroup_value: u32) @This() {
        var self: @This() = .{ .value = .SubgroupsPerWorkgroup };
        self.params[self.param_count] = .{ .literal = @intCast(subgroups_per_workgroup_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SubgroupsPerWorkgroupId` enumerant.
    pub inline fn subgroupsPerWorkgroupId(subgroups_per_workgroup_value: anytype) @This() {
        var self: @This() = .{ .value = .SubgroupsPerWorkgroupId };
        self.params[self.param_count] = .{ .id = builders.id(subgroups_per_workgroup_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LocalSizeId` enumerant.
    pub inline fn localSizeId(x_size_value: anytype, y_size_value_2: anytype, z_size_value_3: anytype) @This() {
        var self: @This() = .{ .value = .LocalSizeId };
        self.params[self.param_count] = .{ .id = builders.id(x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LocalSizeHintId` enumerant.
    pub inline fn localSizeHintId(x_size_hint_value: anytype, y_size_hint_value_2: anytype, z_size_hint_value_3: anytype) @This() {
        var self: @This() = .{ .value = .LocalSizeHintId };
        self.params[self.param_count] = .{ .id = builders.id(x_size_hint_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(y_size_hint_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(z_size_hint_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DenormPreserve` enumerant.
    pub inline fn denormPreserve(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .DenormPreserve };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DenormFlushToZero` enumerant.
    pub inline fn denormFlushToZero(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .DenormFlushToZero };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SignedZeroInfNanPreserve` enumerant.
    pub inline fn signedZeroInfNanPreserve(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .SignedZeroInfNanPreserve };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `RoundingModeRTE` enumerant.
    pub inline fn roundingModeRTE(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .RoundingModeRTE };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `RoundingModeRTZ` enumerant.
    pub inline fn roundingModeRTZ(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .RoundingModeRTZ };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `TileShadingRateQCOM` enumerant.
    pub inline fn tileShadingRateQCOM(x_rate_value: u32, y_rate_value_2: u32, z_rate_value_3: u32) @This() {
        var self: @This() = .{ .value = .TileShadingRateQCOM };
        self.params[self.param_count] = .{ .literal = @intCast(x_rate_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(y_rate_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(z_rate_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `IsApiEntryAMDX` enumerant.
    pub inline fn isApiEntryAMDX(is_entry_value: anytype) @This() {
        var self: @This() = .{ .value = .IsApiEntryAMDX };
        self.params[self.param_count] = .{ .id = builders.id(is_entry_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxNodeRecursionAMDX` enumerant.
    pub inline fn maxNodeRecursionAMDX(number_of_recursions_value: anytype) @This() {
        var self: @This() = .{ .value = .MaxNodeRecursionAMDX };
        self.params[self.param_count] = .{ .id = builders.id(number_of_recursions_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `StaticNumWorkgroupsAMDX` enumerant.
    pub inline fn staticNumWorkgroupsAMDX(x_size_value: anytype, y_size_value_2: anytype, z_size_value_3: anytype) @This() {
        var self: @This() = .{ .value = .StaticNumWorkgroupsAMDX };
        self.params[self.param_count] = .{ .id = builders.id(x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ShaderIndexAMDX` enumerant.
    pub inline fn shaderIndexAMDX(shader_index_value: anytype) @This() {
        var self: @This() = .{ .value = .ShaderIndexAMDX };
        self.params[self.param_count] = .{ .id = builders.id(shader_index_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxNumWorkgroupsAMDX` enumerant.
    pub inline fn maxNumWorkgroupsAMDX(x_size_value: anytype, y_size_value_2: anytype, z_size_value_3: anytype) @This() {
        var self: @This() = .{ .value = .MaxNumWorkgroupsAMDX };
        self.params[self.param_count] = .{ .id = builders.id(x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SharesInputWithAMDX` enumerant.
    pub inline fn sharesInputWithAMDX(node_name_value: anytype, shader_index_value_2: anytype) @This() {
        var self: @This() = .{ .value = .SharesInputWithAMDX };
        self.params[self.param_count] = .{ .id = builders.id(node_name_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(shader_index_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `OutputPrimitivesEXT` enumerant.
    pub inline fn outputPrimitivesEXT(primitive_count_value: u32) @This() {
        var self: @This() = .{ .value = .OutputPrimitivesEXT };
        self.params[self.param_count] = .{ .literal = @intCast(primitive_count_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SharedLocalMemorySizeINTEL` enumerant.
    pub inline fn sharedLocalMemorySizeINTEL(size_value: u32) @This() {
        var self: @This() = .{ .value = .SharedLocalMemorySizeINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(size_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `RoundingModeRTPINTEL` enumerant.
    pub inline fn roundingModeRTPINTEL(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .RoundingModeRTPINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `RoundingModeRTNINTEL` enumerant.
    pub inline fn roundingModeRTNINTEL(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .RoundingModeRTNINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FloatingPointModeALTINTEL` enumerant.
    pub inline fn floatingPointModeALTINTEL(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .FloatingPointModeALTINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FloatingPointModeIEEEINTEL` enumerant.
    pub inline fn floatingPointModeIEEEINTEL(target_width_value: u32) @This() {
        var self: @This() = .{ .value = .FloatingPointModeIEEEINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxWorkgroupSizeINTEL` enumerant.
    pub inline fn maxWorkgroupSizeINTEL(max_x_size_value: u32, max_y_size_value_2: u32, max_z_size_value_3: u32) @This() {
        var self: @This() = .{ .value = .MaxWorkgroupSizeINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(max_x_size_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(max_y_size_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(max_z_size_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxWorkDimINTEL` enumerant.
    pub inline fn maxWorkDimINTEL(max_dimensions_value: u32) @This() {
        var self: @This() = .{ .value = .MaxWorkDimINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(max_dimensions_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NumSIMDWorkitemsINTEL` enumerant.
    pub inline fn numSIMDWorkitemsINTEL(vector_width_value: u32) @This() {
        var self: @This() = .{ .value = .NumSIMDWorkitemsINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(vector_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SchedulerTargetFmaxMhzINTEL` enumerant.
    pub inline fn schedulerTargetFmaxMhzINTEL(target_fmax_value: u32) @This() {
        var self: @This() = .{ .value = .SchedulerTargetFmaxMhzINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_fmax_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FPFastMathDefault` enumerant.
    pub inline fn fpfastMathDefault(target_type_value: anytype, fast_math_mode_value_2: anytype) @This() {
        var self: @This() = .{ .value = .FPFastMathDefault };
        self.params[self.param_count] = .{ .id = builders.id(target_type_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .id = builders.id(fast_math_mode_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `OpacityMicromapIdKHR` enumerant.
    pub inline fn opacityMicromapIdKHR(enable_value: anytype) @This() {
        var self: @This() = .{ .value = .OpacityMicromapIdKHR };
        self.params[self.param_count] = .{ .id = builders.id(enable_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `StreamingInterfaceINTEL` enumerant.
    pub inline fn streamingInterfaceINTEL(stall_free_return_value: u32) @This() {
        var self: @This() = .{ .value = .StreamingInterfaceINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(stall_free_return_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `RegisterMapInterfaceINTEL` enumerant.
    pub inline fn registerMapInterfaceINTEL(wait_for_done_write_value: u32) @This() {
        var self: @This() = .{ .value = .RegisterMapInterfaceINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(wait_for_done_write_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NamedBarrierCountINTEL` enumerant.
    pub inline fn namedBarrierCountINTEL(barrier_count_value: u32) @This() {
        var self: @This() = .{ .value = .NamedBarrierCountINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(barrier_count_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaximumRegistersINTEL` enumerant.
    pub inline fn maximumRegistersINTEL(number_of_registers_value: u32) @This() {
        var self: @This() = .{ .value = .MaximumRegistersINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(number_of_registers_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaximumRegistersIdINTEL` enumerant.
    pub inline fn maximumRegistersIdINTEL(number_of_registers_value: anytype) @This() {
        var self: @This() = .{ .value = .MaximumRegistersIdINTEL };
        self.params[self.param_count] = .{ .id = builders.id(number_of_registers_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NamedMaximumRegistersINTEL` enumerant.
    pub inline fn namedMaximumRegistersINTEL(named_maximum_number_of_registers_value: NamedMaximumNumberOfRegisters) @This() {
        var self: @This() = .{ .value = .NamedMaximumRegistersINTEL };
        self.params[self.param_count] = .{ .literal = @backingInt(named_maximum_number_of_registers_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`ExecutionMode`].
pub const execution_mode_flags = [_]BitFlag{
    .{ .mask = 0, .name = "Invocations", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 1, .name = "SpacingEqual", .parameters = &.{} },
    .{ .mask = 2, .name = "SpacingFractionalEven", .parameters = &.{} },
    .{ .mask = 3, .name = "SpacingFractionalOdd", .parameters = &.{} },
    .{ .mask = 4, .name = "VertexOrderCw", .parameters = &.{} },
    .{ .mask = 5, .name = "VertexOrderCcw", .parameters = &.{} },
    .{ .mask = 6, .name = "PixelCenterInteger", .parameters = &.{} },
    .{ .mask = 7, .name = "OriginUpperLeft", .parameters = &.{} },
    .{ .mask = 8, .name = "OriginLowerLeft", .parameters = &.{} },
    .{ .mask = 9, .name = "EarlyFragmentTests", .parameters = &.{} },
    .{ .mask = 10, .name = "PointMode", .parameters = &.{} },
    .{ .mask = 11, .name = "Xfb", .parameters = &.{} },
    .{ .mask = 12, .name = "DepthReplacing", .parameters = &.{} },
    .{ .mask = 14, .name = "DepthGreater", .parameters = &.{} },
    .{ .mask = 15, .name = "DepthLess", .parameters = &.{} },
    .{ .mask = 16, .name = "DepthUnchanged", .parameters = &.{} },
    .{ .mask = 17, .name = "LocalSize", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 18, .name = "LocalSizeHint", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 19, .name = "InputPoints", .parameters = &.{} },
    .{ .mask = 20, .name = "InputLines", .parameters = &.{} },
    .{ .mask = 21, .name = "InputLinesAdjacency", .parameters = &.{} },
    .{ .mask = 22, .name = "Triangles", .parameters = &.{} },
    .{ .mask = 23, .name = "InputTrianglesAdjacency", .parameters = &.{} },
    .{ .mask = 24, .name = "Quads", .parameters = &.{} },
    .{ .mask = 25, .name = "Isolines", .parameters = &.{} },
    .{ .mask = 26, .name = "OutputVertices", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 27, .name = "OutputPoints", .parameters = &.{} },
    .{ .mask = 28, .name = "OutputLineStrip", .parameters = &.{} },
    .{ .mask = 29, .name = "OutputTriangleStrip", .parameters = &.{} },
    .{ .mask = 30, .name = "VecTypeHint", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 31, .name = "ContractionOff", .parameters = &.{} },
    .{ .mask = 33, .name = "Initializer", .parameters = &.{} },
    .{ .mask = 34, .name = "Finalizer", .parameters = &.{} },
    .{ .mask = 35, .name = "SubgroupSize", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 36, .name = "SubgroupsPerWorkgroup", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 37, .name = "SubgroupsPerWorkgroupId", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 38, .name = "LocalSizeId", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 39, .name = "LocalSizeHintId", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 4169, .name = "NonCoherentColorAttachmentReadEXT", .parameters = &.{} },
    .{ .mask = 4170, .name = "NonCoherentDepthAttachmentReadEXT", .parameters = &.{} },
    .{ .mask = 4171, .name = "NonCoherentStencilAttachmentReadEXT", .parameters = &.{} },
    .{ .mask = 4421, .name = "SubgroupUniformControlFlowKHR", .parameters = &.{} },
    .{ .mask = 4446, .name = "PostDepthCoverage", .parameters = &.{} },
    .{ .mask = 4459, .name = "DenormPreserve", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4460, .name = "DenormFlushToZero", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4461, .name = "SignedZeroInfNanPreserve", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4462, .name = "RoundingModeRTE", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4463, .name = "RoundingModeRTZ", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4489, .name = "NonCoherentTileAttachmentReadQCOM", .parameters = &.{} },
    .{ .mask = 4490, .name = "TileShadingRateQCOM", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 4507, .name = "SubgroupSizeHalfQCOM", .parameters = &.{} },
    .{ .mask = 4508, .name = "SubgroupSizeFullQCOM", .parameters = &.{} },
    .{ .mask = 5017, .name = "EarlyAndLateFragmentTestsAMD", .parameters = &.{} },
    .{ .mask = 5027, .name = "StencilRefReplacingEXT", .parameters = &.{} },
    .{ .mask = 5069, .name = "CoalescingAMDX", .parameters = &.{} },
    .{ .mask = 5070, .name = "IsApiEntryAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5071, .name = "MaxNodeRecursionAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5072, .name = "StaticNumWorkgroupsAMDX", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 5073, .name = "ShaderIndexAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5077, .name = "MaxNumWorkgroupsAMDX", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 5079, .name = "StencilRefUnchangedFrontAMD", .parameters = &.{} },
    .{ .mask = 5080, .name = "StencilRefGreaterFrontAMD", .parameters = &.{} },
    .{ .mask = 5081, .name = "StencilRefLessFrontAMD", .parameters = &.{} },
    .{ .mask = 5082, .name = "StencilRefUnchangedBackAMD", .parameters = &.{} },
    .{ .mask = 5083, .name = "StencilRefGreaterBackAMD", .parameters = &.{} },
    .{ .mask = 5084, .name = "StencilRefLessBackAMD", .parameters = &.{} },
    .{ .mask = 5088, .name = "QuadDerivativesKHR", .parameters = &.{} },
    .{ .mask = 5089, .name = "RequireFullQuadsKHR", .parameters = &.{} },
    .{ .mask = 5102, .name = "SharesInputWithAMDX", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 5157, .name = "ArithmeticPoisonKHR", .parameters = &.{} },
    .{ .mask = 5269, .name = "OutputLinesEXT", .parameters = &.{} },
    .{ .mask = 5270, .name = "OutputPrimitivesEXT", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5289, .name = "DerivativeGroupQuadsKHR", .parameters = &.{} },
    .{ .mask = 5290, .name = "DerivativeGroupLinearKHR", .parameters = &.{} },
    .{ .mask = 5298, .name = "OutputTrianglesEXT", .parameters = &.{} },
    .{ .mask = 5366, .name = "PixelInterlockOrderedEXT", .parameters = &.{} },
    .{ .mask = 5367, .name = "PixelInterlockUnorderedEXT", .parameters = &.{} },
    .{ .mask = 5368, .name = "SampleInterlockOrderedEXT", .parameters = &.{} },
    .{ .mask = 5369, .name = "SampleInterlockUnorderedEXT", .parameters = &.{} },
    .{ .mask = 5370, .name = "ShadingRateInterlockOrderedEXT", .parameters = &.{} },
    .{ .mask = 5371, .name = "ShadingRateInterlockUnorderedEXT", .parameters = &.{} },
    .{ .mask = 5427, .name = "Shader64BitIndexingEXT", .parameters = &.{} },
    .{ .mask = 5618, .name = "SharedLocalMemorySizeINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5620, .name = "RoundingModeRTPINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5621, .name = "RoundingModeRTNINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5622, .name = "FloatingPointModeALTINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5623, .name = "FloatingPointModeIEEEINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5893, .name = "MaxWorkgroupSizeINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5894, .name = "MaxWorkDimINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5895, .name = "NoGlobalOffsetINTEL", .parameters = &.{} },
    .{ .mask = 5896, .name = "NumSIMDWorkitemsINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5903, .name = "SchedulerTargetFmaxMhzINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6023, .name = "MaximallyReconvergesKHR", .parameters = &.{} },
    .{ .mask = 6028, .name = "FPFastMathDefault", .parameters = &.{
        .{ .kind = .id },
        .{ .kind = .id },
    } },
    .{ .mask = 6031, .name = "OpacityMicromapIdKHR", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 6154, .name = "StreamingInterfaceINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6160, .name = "RegisterMapInterfaceINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6417, .name = "NamedBarrierCountINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6461, .name = "MaximumRegistersINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6462, .name = "MaximumRegistersIdINTEL", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 6463, .name = "NamedMaximumRegistersINTEL", .parameters = &.{
        .{ .kind = .value_enum },
    } },
};

/// The SPIR-V `StorageClass` enumerant type.
pub const StorageClass = enum(u32) {
    UniformConstant = 0,
    Input = 1,
    Uniform = 2,
    Output = 3,
    Workgroup = 4,
    CrossWorkgroup = 5,
    Private = 6,
    Function = 7,
    Generic = 8,
    PushConstant = 9,
    AtomicCounter = 10,
    Image = 11,
    StorageBuffer = 12,
    TileImageEXT = 4172,
    TileAttachmentQCOM = 4491,
    NodePayloadAMDX = 5068,
    CallableDataKHR = 5328,
    IncomingCallableDataKHR = 5329,
    RayPayloadKHR = 5338,
    HitAttributeKHR = 5339,
    IncomingRayPayloadKHR = 5342,
    ShaderRecordBufferKHR = 5343,
    PhysicalStorageBuffer = 5349,
    HitObjectAttributeNV = 5385,
    TaskPayloadWorkgroupEXT = 5402,
    HitObjectAttributeEXT = 5411,
    CodeSectionINTEL = 5605,
    DeviceOnlyALTERA = 5936,
    HostOnlyALTERA = 5937,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        4172,
        4491,
        5068,
        5328,
        5329,
        5338,
        5339,
        5342,
        5343,
        5349,
        5385,
        5402,
        5411,
        5605,
        5936,
        5937,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `Dim` enumerant type.
pub const Dim = enum(u32) {
    @"1D" = 0,
    @"2D" = 1,
    @"3D" = 2,
    Cube = 3,
    Rect = 4,
    Buffer = 5,
    SubpassData = 6,
    TileImageDataEXT = 4173,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        4173,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `SamplerAddressingMode` enumerant type.
pub const SamplerAddressingMode = enum(u32) {
    None = 0,
    ClampToEdge = 1,
    Clamp = 2,
    Repeat = 3,
    RepeatMirrored = 4,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `SamplerFilterMode` enumerant type.
pub const SamplerFilterMode = enum(u32) {
    Nearest = 0,
    Linear = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `ImageFormat` enumerant type.
pub const ImageFormat = enum(u32) {
    Unknown = 0,
    Rgba32f = 1,
    Rgba16f = 2,
    R32f = 3,
    Rgba8 = 4,
    Rgba8Snorm = 5,
    Rg32f = 6,
    Rg16f = 7,
    R11fG11fB10f = 8,
    R16f = 9,
    Rgba16 = 10,
    Rgb10A2 = 11,
    Rg16 = 12,
    Rg8 = 13,
    R16 = 14,
    R8 = 15,
    Rgba16Snorm = 16,
    Rg16Snorm = 17,
    Rg8Snorm = 18,
    R16Snorm = 19,
    R8Snorm = 20,
    Rgba32i = 21,
    Rgba16i = 22,
    Rgba8i = 23,
    R32i = 24,
    Rg32i = 25,
    Rg16i = 26,
    Rg8i = 27,
    R16i = 28,
    R8i = 29,
    Rgba32ui = 30,
    Rgba16ui = 31,
    Rgba8ui = 32,
    R32ui = 33,
    Rgb10a2ui = 34,
    Rg32ui = 35,
    Rg16ui = 36,
    Rg8ui = 37,
    R16ui = 38,
    R8ui = 39,
    R64ui = 40,
    R64i = 41,
    NV12QCOM = 4510,
    NV12YQCOM = 4511,
    NV12UVQCOM = 4512,
    P010QCOM = 4513,
    P010YQCOM = 4514,
    P010UVQCOM = 4515,
    TP10QCOM = 4516,
    TP10YQCOM = 4517,
    TP10UVQCOM = 4518,
    UNORM_MIPI10QCOM = 4519,
    UNORM_MIPI12QCOM = 4520,
    UNSIGNED_MIPI10QCOM = 4521,
    UNSIGNED_MIPI12QCOM = 4522,
    CompressedRGBAQCOM = 4523,
    CompressedRGBxQCOM = 4524,
    CompressedNV12QCOM = 4525,
    CompressedNV12YQCOM = 4526,
    CompressedNV12UVQCOM = 4527,
    CompressedP010QCOM = 4528,
    CompressedP010YQCOM = 4529,
    CompressedP010UVQCOM = 4530,
    CompressedTP10QCOM = 4531,
    CompressedTP10YQCOM = 4532,
    CompressedTP10UVQCOM = 4533,
    CompressedNV124RQCOM = 4534,
    CompressedNV124RYQCOM = 4535,
    CompressedNV124RUVQCOM = 4536,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        4510,
        4511,
        4512,
        4513,
        4514,
        4515,
        4516,
        4517,
        4518,
        4519,
        4520,
        4521,
        4522,
        4523,
        4524,
        4525,
        4526,
        4527,
        4528,
        4529,
        4530,
        4531,
        4532,
        4533,
        4534,
        4535,
        4536,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `ImageChannelOrder` enumerant type.
pub const ImageChannelOrder = enum(u32) {
    R = 0,
    A = 1,
    RG = 2,
    RA = 3,
    RGB = 4,
    RGBA = 5,
    BGRA = 6,
    ARGB = 7,
    Intensity = 8,
    Luminance = 9,
    Rx = 10,
    RGx = 11,
    RGBx = 12,
    Depth = 13,
    DepthStencil = 14,
    sRGB = 15,
    sRGBx = 16,
    sRGBA = 17,
    sBGRA = 18,
    ABGR = 19,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `ImageChannelDataType` enumerant type.
pub const ImageChannelDataType = enum(u32) {
    SnormInt8 = 0,
    SnormInt16 = 1,
    UnormInt8 = 2,
    UnormInt16 = 3,
    UnormShort565 = 4,
    UnormShort555 = 5,
    UnormInt101010 = 6,
    SignedInt8 = 7,
    SignedInt16 = 8,
    SignedInt32 = 9,
    UnsignedInt8 = 10,
    UnsignedInt16 = 11,
    UnsignedInt32 = 12,
    HalfFloat = 13,
    Float = 14,
    UnormInt24 = 15,
    UnormInt101010_2 = 16,
    UnormInt10X6EXT = 17,
    UnsignedIntRaw10EXT = 19,
    UnsignedIntRaw12EXT = 20,
    UnormInt2_101010EXT = 21,
    UnsignedInt10X6EXT = 22,
    UnsignedInt12X4EXT = 23,
    UnsignedInt14X2EXT = 24,
    UnormInt12X4EXT = 25,
    UnormInt14X2EXT = 26,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `FPRoundingMode` enumerant type.
pub const FPRoundingMode = enum(u32) {
    RTE = 0,
    RTZ = 1,
    RTP = 2,
    RTN = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `FPDenormMode` enumerant type.
pub const FPDenormMode = enum(u32) {
    Preserve = 0,
    FlushToZero = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `QuantizationModes` enumerant type.
pub const QuantizationModes = enum(u32) {
    TRN = 0,
    TRN_ZERO = 1,
    RND = 2,
    RND_ZERO = 3,
    RND_INF = 4,
    RND_MIN_INF = 5,
    RND_CONV = 6,
    RND_CONV_ODD = 7,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `FPOperationMode` enumerant type.
pub const FPOperationMode = enum(u32) {
    IEEE = 0,
    ALT = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `OverflowModes` enumerant type.
pub const OverflowModes = enum(u32) {
    WRAP = 0,
    SAT = 1,
    SAT_ZERO = 2,
    SAT_SYM = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `LinkageType` enumerant type.
pub const LinkageType = enum(u32) {
    Export = 0,
    Import = 1,
    LinkOnceODR = 2,
    WeakAMD = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `AccessQualifier` enumerant type.
pub const AccessQualifier = enum(u32) {
    ReadOnly = 0,
    WriteOnly = 1,
    ReadWrite = 2,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `HostAccessQualifier` enumerant type.
pub const HostAccessQualifier = enum(u32) {
    NoneINTEL = 0,
    ReadINTEL = 1,
    WriteINTEL = 2,
    ReadWriteINTEL = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `FunctionParameterAttribute` enumerant type.
pub const FunctionParameterAttribute = enum(u32) {
    Zext = 0,
    Sext = 1,
    ByVal = 2,
    Sret = 3,
    NoAlias = 4,
    NoCapture = 5,
    NoWrite = 6,
    NoReadWrite = 7,
    RuntimeAlignedALTERA = 5940,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        5940,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The raw SPIR-V `Decoration` enumerants.
pub const DecorationKind = enum(u32) {
    RelaxedPrecision = 0,
    SpecId = 1,
    Block = 2,
    BufferBlock = 3,
    RowMajor = 4,
    ColMajor = 5,
    ArrayStride = 6,
    MatrixStride = 7,
    GLSLShared = 8,
    GLSLPacked = 9,
    CPacked = 10,
    BuiltIn = 11,
    NoPerspective = 13,
    Flat = 14,
    Patch = 15,
    Centroid = 16,
    Sample = 17,
    Invariant = 18,
    Restrict = 19,
    Aliased = 20,
    Volatile = 21,
    Constant = 22,
    Coherent = 23,
    NonWritable = 24,
    NonReadable = 25,
    Uniform = 26,
    UniformId = 27,
    SaturatedConversion = 28,
    Stream = 29,
    Location = 30,
    Component = 31,
    Index = 32,
    Binding = 33,
    DescriptorSet = 34,
    Offset = 35,
    XfbBuffer = 36,
    XfbStride = 37,
    FuncParamAttr = 38,
    FPRoundingMode = 39,
    FPFastMathMode = 40,
    LinkageAttributes = 41,
    NoContraction = 42,
    InputAttachmentIndex = 43,
    Alignment = 44,
    MaxByteOffset = 45,
    AlignmentId = 46,
    MaxByteOffsetId = 47,
    SaturatedToLargestFloat8NormalConversionEXT = 4216,
    NoSignedWrap = 4469,
    NoUnsignedWrap = 4470,
    WeightTextureQCOM = 4487,
    BlockMatchTextureQCOM = 4488,
    BlockMatchSamplerQCOM = 4499,
    ExplicitInterpAMD = 4999,
    NodeSharesPayloadLimitsWithAMDX = 5019,
    NodeMaxPayloadsAMDX = 5020,
    TrackFinishWritingAMDX = 5078,
    PayloadNodeNameAMDX = 5091,
    PayloadNodeBaseIndexAMDX = 5098,
    PayloadNodeSparseArrayAMDX = 5099,
    PayloadNodeArraySizeAMDX = 5100,
    PayloadDispatchIndirectAMDX = 5105,
    ArrayStrideIdEXT = 5124,
    OffsetIdEXT = 5125,
    UTFEncodedKHR = 5145,
    OverrideCoverageNV = 5248,
    PassthroughNV = 5250,
    ViewportRelativeNV = 5252,
    SecondaryViewportRelativeNV = 5256,
    PerPrimitiveEXT = 5271,
    PerViewNV = 5272,
    PerTaskNV = 5273,
    PerVertexKHR = 5285,
    NonUniform = 5300,
    RestrictPointer = 5355,
    AliasedPointer = 5356,
    MemberOffsetNV = 5358,
    HitObjectShaderRecordBufferNV = 5386,
    HitObjectShaderRecordBufferEXT = 5389,
    BankNV = 5397,
    BindlessSamplerNV = 5398,
    BindlessImageNV = 5399,
    BoundSamplerNV = 5400,
    BoundImageNV = 5401,
    CooperativeMatrixTransposeEXT = 5440,
    SIMTCallINTEL = 5599,
    ReferencedIndirectlyINTEL = 5602,
    ClobberINTEL = 5607,
    SideEffectsINTEL = 5608,
    VectorComputeVariableINTEL = 5624,
    FuncParamIOKindINTEL = 5625,
    VectorComputeFunctionINTEL = 5626,
    StackCallINTEL = 5627,
    GlobalVariableOffsetINTEL = 5628,
    CounterBuffer = 5634,
    UserSemantic = 5635,
    UserTypeGOOGLE = 5636,
    FunctionRoundingModeINTEL = 5822,
    FunctionDenormModeINTEL = 5823,
    RegisterALTERA = 5825,
    MemoryALTERA = 5826,
    NumbanksALTERA = 5827,
    BankwidthALTERA = 5828,
    MaxPrivateCopiesALTERA = 5829,
    SinglepumpALTERA = 5830,
    DoublepumpALTERA = 5831,
    MaxReplicatesALTERA = 5832,
    SimpleDualPortALTERA = 5833,
    MergeALTERA = 5834,
    BankBitsALTERA = 5835,
    ForcePow2DepthALTERA = 5836,
    StridesizeALTERA = 5883,
    WordsizeALTERA = 5884,
    TrueDualPortALTERA = 5885,
    BurstCoalesceALTERA = 5899,
    CacheSizeALTERA = 5900,
    DontStaticallyCoalesceALTERA = 5901,
    PrefetchALTERA = 5902,
    StallEnableALTERA = 5905,
    FuseLoopsInFunctionALTERA = 5907,
    MathOpDSPModeALTERA = 5909,
    AliasScopeINTEL = 5914,
    NoAliasINTEL = 5915,
    InitiationIntervalALTERA = 5917,
    MaxConcurrencyALTERA = 5918,
    PipelineEnableALTERA = 5919,
    BufferLocationALTERA = 5921,
    IOPipeStorageALTERA = 5944,
    FunctionFloatingPointModeINTEL = 6080,
    SingleElementVectorINTEL = 6085,
    VectorComputeCallableFunctionINTEL = 6087,
    MediaBlockIOINTEL = 6140,
    StallFreeALTERA = 6151,
    FPMaxErrorDecorationINTEL = 6170,
    LatencyControlLabelALTERA = 6172,
    LatencyControlConstraintALTERA = 6173,
    ConduitKernelArgumentALTERA = 6175,
    RegisterMapKernelArgumentALTERA = 6176,
    MMHostInterfaceAddressWidthALTERA = 6177,
    MMHostInterfaceDataWidthALTERA = 6178,
    MMHostInterfaceLatencyALTERA = 6179,
    MMHostInterfaceReadWriteModeALTERA = 6180,
    MMHostInterfaceMaxBurstALTERA = 6181,
    MMHostInterfaceWaitRequestALTERA = 6182,
    StableKernelArgumentALTERA = 6183,
    HostAccessINTEL = 6188,
    InitModeALTERA = 6190,
    ImplementInRegisterMapALTERA = 6191,
    ConditionalINTEL = 6247,
    CacheControlLoadINTEL = 6442,
    CacheControlStoreINTEL = 6443,
    IntrinsicSAMSUNG = 7040,

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        return switch (value) {
            0 => .RelaxedPrecision,
            1 => .SpecId,
            2 => .Block,
            3 => .BufferBlock,
            4 => .RowMajor,
            5 => .ColMajor,
            6 => .ArrayStride,
            7 => .MatrixStride,
            8 => .GLSLShared,
            9 => .GLSLPacked,
            10 => .CPacked,
            11 => .BuiltIn,
            13 => .NoPerspective,
            14 => .Flat,
            15 => .Patch,
            16 => .Centroid,
            17 => .Sample,
            18 => .Invariant,
            19 => .Restrict,
            20 => .Aliased,
            21 => .Volatile,
            22 => .Constant,
            23 => .Coherent,
            24 => .NonWritable,
            25 => .NonReadable,
            26 => .Uniform,
            27 => .UniformId,
            28 => .SaturatedConversion,
            29 => .Stream,
            30 => .Location,
            31 => .Component,
            32 => .Index,
            33 => .Binding,
            34 => .DescriptorSet,
            35 => .Offset,
            36 => .XfbBuffer,
            37 => .XfbStride,
            38 => .FuncParamAttr,
            39 => .FPRoundingMode,
            40 => .FPFastMathMode,
            41 => .LinkageAttributes,
            42 => .NoContraction,
            43 => .InputAttachmentIndex,
            44 => .Alignment,
            45 => .MaxByteOffset,
            46 => .AlignmentId,
            47 => .MaxByteOffsetId,
            4216 => .SaturatedToLargestFloat8NormalConversionEXT,
            4469 => .NoSignedWrap,
            4470 => .NoUnsignedWrap,
            4487 => .WeightTextureQCOM,
            4488 => .BlockMatchTextureQCOM,
            4499 => .BlockMatchSamplerQCOM,
            4999 => .ExplicitInterpAMD,
            5019 => .NodeSharesPayloadLimitsWithAMDX,
            5020 => .NodeMaxPayloadsAMDX,
            5078 => .TrackFinishWritingAMDX,
            5091 => .PayloadNodeNameAMDX,
            5098 => .PayloadNodeBaseIndexAMDX,
            5099 => .PayloadNodeSparseArrayAMDX,
            5100 => .PayloadNodeArraySizeAMDX,
            5105 => .PayloadDispatchIndirectAMDX,
            5124 => .ArrayStrideIdEXT,
            5125 => .OffsetIdEXT,
            5145 => .UTFEncodedKHR,
            5248 => .OverrideCoverageNV,
            5250 => .PassthroughNV,
            5252 => .ViewportRelativeNV,
            5256 => .SecondaryViewportRelativeNV,
            5271 => .PerPrimitiveEXT,
            5272 => .PerViewNV,
            5273 => .PerTaskNV,
            5285 => .PerVertexKHR,
            5300 => .NonUniform,
            5355 => .RestrictPointer,
            5356 => .AliasedPointer,
            5358 => .MemberOffsetNV,
            5386 => .HitObjectShaderRecordBufferNV,
            5389 => .HitObjectShaderRecordBufferEXT,
            5397 => .BankNV,
            5398 => .BindlessSamplerNV,
            5399 => .BindlessImageNV,
            5400 => .BoundSamplerNV,
            5401 => .BoundImageNV,
            5440 => .CooperativeMatrixTransposeEXT,
            5599 => .SIMTCallINTEL,
            5602 => .ReferencedIndirectlyINTEL,
            5607 => .ClobberINTEL,
            5608 => .SideEffectsINTEL,
            5624 => .VectorComputeVariableINTEL,
            5625 => .FuncParamIOKindINTEL,
            5626 => .VectorComputeFunctionINTEL,
            5627 => .StackCallINTEL,
            5628 => .GlobalVariableOffsetINTEL,
            5634 => .CounterBuffer,
            5635 => .UserSemantic,
            5636 => .UserTypeGOOGLE,
            5822 => .FunctionRoundingModeINTEL,
            5823 => .FunctionDenormModeINTEL,
            5825 => .RegisterALTERA,
            5826 => .MemoryALTERA,
            5827 => .NumbanksALTERA,
            5828 => .BankwidthALTERA,
            5829 => .MaxPrivateCopiesALTERA,
            5830 => .SinglepumpALTERA,
            5831 => .DoublepumpALTERA,
            5832 => .MaxReplicatesALTERA,
            5833 => .SimpleDualPortALTERA,
            5834 => .MergeALTERA,
            5835 => .BankBitsALTERA,
            5836 => .ForcePow2DepthALTERA,
            5883 => .StridesizeALTERA,
            5884 => .WordsizeALTERA,
            5885 => .TrueDualPortALTERA,
            5899 => .BurstCoalesceALTERA,
            5900 => .CacheSizeALTERA,
            5901 => .DontStaticallyCoalesceALTERA,
            5902 => .PrefetchALTERA,
            5905 => .StallEnableALTERA,
            5907 => .FuseLoopsInFunctionALTERA,
            5909 => .MathOpDSPModeALTERA,
            5914 => .AliasScopeINTEL,
            5915 => .NoAliasINTEL,
            5917 => .InitiationIntervalALTERA,
            5918 => .MaxConcurrencyALTERA,
            5919 => .PipelineEnableALTERA,
            5921 => .BufferLocationALTERA,
            5944 => .IOPipeStorageALTERA,
            6080 => .FunctionFloatingPointModeINTEL,
            6085 => .SingleElementVectorINTEL,
            6087 => .VectorComputeCallableFunctionINTEL,
            6140 => .MediaBlockIOINTEL,
            6151 => .StallFreeALTERA,
            6170 => .FPMaxErrorDecorationINTEL,
            6172 => .LatencyControlLabelALTERA,
            6173 => .LatencyControlConstraintALTERA,
            6175 => .ConduitKernelArgumentALTERA,
            6176 => .RegisterMapKernelArgumentALTERA,
            6177 => .MMHostInterfaceAddressWidthALTERA,
            6178 => .MMHostInterfaceDataWidthALTERA,
            6179 => .MMHostInterfaceLatencyALTERA,
            6180 => .MMHostInterfaceReadWriteModeALTERA,
            6181 => .MMHostInterfaceMaxBurstALTERA,
            6182 => .MMHostInterfaceWaitRequestALTERA,
            6183 => .StableKernelArgumentALTERA,
            6188 => .HostAccessINTEL,
            6190 => .InitModeALTERA,
            6191 => .ImplementInRegisterMapALTERA,
            6247 => .ConditionalINTEL,
            6442 => .CacheControlLoadINTEL,
            6443 => .CacheControlStoreINTEL,
            7040 => .IntrinsicSAMSUNG,
            else => null,
        };
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};
/// A SPIR-V `Decoration` operand including the parameters required by its enumerant.
pub const Decoration = struct {
    /// The raw enumerant.
    value: DecorationKind,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the enumerant, in specification order.
    params: [max_value_params]types.BitParam = undefined,

    /// Builds a value from a raw enumerant and a parameter list.
    pub inline fn fromRaw(value: DecorationKind, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .value = value, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, or a value of this type
    /// into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .value = @fromBackingInt(@intCast(@backingInt(value))) },
            else => @compileError("Expected a `Decoration` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "RelaxedPrecision")) {
            return .{ .value = .RelaxedPrecision };
        }
        if (comptime std.mem.eql(u8, name, "SpecId")) {
            @compileError("Decoration.SpecId requires parameters; use Decoration.specId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Block")) {
            return .{ .value = .Block };
        }
        if (comptime std.mem.eql(u8, name, "BufferBlock")) {
            return .{ .value = .BufferBlock };
        }
        if (comptime std.mem.eql(u8, name, "RowMajor")) {
            return .{ .value = .RowMajor };
        }
        if (comptime std.mem.eql(u8, name, "ColMajor")) {
            return .{ .value = .ColMajor };
        }
        if (comptime std.mem.eql(u8, name, "ArrayStride")) {
            @compileError("Decoration.ArrayStride requires parameters; use Decoration.arrayStride(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MatrixStride")) {
            @compileError("Decoration.MatrixStride requires parameters; use Decoration.matrixStride(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "GLSLShared")) {
            return .{ .value = .GLSLShared };
        }
        if (comptime std.mem.eql(u8, name, "GLSLPacked")) {
            return .{ .value = .GLSLPacked };
        }
        if (comptime std.mem.eql(u8, name, "CPacked")) {
            return .{ .value = .CPacked };
        }
        if (comptime std.mem.eql(u8, name, "BuiltIn")) {
            @compileError("Decoration.BuiltIn requires parameters; use Decoration.builtIn(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoPerspective")) {
            return .{ .value = .NoPerspective };
        }
        if (comptime std.mem.eql(u8, name, "Flat")) {
            return .{ .value = .Flat };
        }
        if (comptime std.mem.eql(u8, name, "Patch")) {
            return .{ .value = .Patch };
        }
        if (comptime std.mem.eql(u8, name, "Centroid")) {
            return .{ .value = .Centroid };
        }
        if (comptime std.mem.eql(u8, name, "Sample")) {
            return .{ .value = .Sample };
        }
        if (comptime std.mem.eql(u8, name, "Invariant")) {
            return .{ .value = .Invariant };
        }
        if (comptime std.mem.eql(u8, name, "Restrict")) {
            return .{ .value = .Restrict };
        }
        if (comptime std.mem.eql(u8, name, "Aliased")) {
            return .{ .value = .Aliased };
        }
        if (comptime std.mem.eql(u8, name, "Volatile")) {
            return .{ .value = .Volatile };
        }
        if (comptime std.mem.eql(u8, name, "Constant")) {
            return .{ .value = .Constant };
        }
        if (comptime std.mem.eql(u8, name, "Coherent")) {
            return .{ .value = .Coherent };
        }
        if (comptime std.mem.eql(u8, name, "NonWritable")) {
            return .{ .value = .NonWritable };
        }
        if (comptime std.mem.eql(u8, name, "NonReadable")) {
            return .{ .value = .NonReadable };
        }
        if (comptime std.mem.eql(u8, name, "Uniform")) {
            return .{ .value = .Uniform };
        }
        if (comptime std.mem.eql(u8, name, "UniformId")) {
            @compileError("Decoration.UniformId requires parameters; use Decoration.uniformId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SaturatedConversion")) {
            return .{ .value = .SaturatedConversion };
        }
        if (comptime std.mem.eql(u8, name, "Stream")) {
            @compileError("Decoration.Stream requires parameters; use Decoration.stream(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Location")) {
            @compileError("Decoration.Location requires parameters; use Decoration.location(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Component")) {
            @compileError("Decoration.Component requires parameters; use Decoration.component(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Index")) {
            @compileError("Decoration.Index requires parameters; use Decoration.index(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Binding")) {
            @compileError("Decoration.Binding requires parameters; use Decoration.binding(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DescriptorSet")) {
            @compileError("Decoration.DescriptorSet requires parameters; use Decoration.descriptorSet(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Offset")) {
            @compileError("Decoration.Offset requires parameters; use Decoration.offset(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "XfbBuffer")) {
            @compileError("Decoration.XfbBuffer requires parameters; use Decoration.xfbBuffer(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "XfbStride")) {
            @compileError("Decoration.XfbStride requires parameters; use Decoration.xfbStride(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FuncParamAttr")) {
            @compileError("Decoration.FuncParamAttr requires parameters; use Decoration.funcParamAttr(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FPRoundingMode")) {
            @compileError("Decoration.FPRoundingMode requires parameters; use Decoration.fproundingMode(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FPFastMathMode")) {
            @compileError("Decoration.FPFastMathMode requires parameters; use Decoration.fpfastMathMode(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LinkageAttributes")) {
            @compileError("Decoration.LinkageAttributes requires parameters; use Decoration.linkageAttributes(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoContraction")) {
            return .{ .value = .NoContraction };
        }
        if (comptime std.mem.eql(u8, name, "InputAttachmentIndex")) {
            @compileError("Decoration.InputAttachmentIndex requires parameters; use Decoration.inputAttachmentIndex(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "Alignment")) {
            @compileError("Decoration.Alignment requires parameters; use Decoration.alignment(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxByteOffset")) {
            @compileError("Decoration.MaxByteOffset requires parameters; use Decoration.maxByteOffset(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "AlignmentId")) {
            @compileError("Decoration.AlignmentId requires parameters; use Decoration.alignmentId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxByteOffsetId")) {
            @compileError("Decoration.MaxByteOffsetId requires parameters; use Decoration.maxByteOffsetId(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SaturatedToLargestFloat8NormalConversionEXT")) {
            return .{ .value = .SaturatedToLargestFloat8NormalConversionEXT };
        }
        if (comptime std.mem.eql(u8, name, "NoSignedWrap")) {
            return .{ .value = .NoSignedWrap };
        }
        if (comptime std.mem.eql(u8, name, "NoUnsignedWrap")) {
            return .{ .value = .NoUnsignedWrap };
        }
        if (comptime std.mem.eql(u8, name, "WeightTextureQCOM")) {
            return .{ .value = .WeightTextureQCOM };
        }
        if (comptime std.mem.eql(u8, name, "BlockMatchTextureQCOM")) {
            return .{ .value = .BlockMatchTextureQCOM };
        }
        if (comptime std.mem.eql(u8, name, "BlockMatchSamplerQCOM")) {
            return .{ .value = .BlockMatchSamplerQCOM };
        }
        if (comptime std.mem.eql(u8, name, "ExplicitInterpAMD")) {
            return .{ .value = .ExplicitInterpAMD };
        }
        if (comptime std.mem.eql(u8, name, "NodeSharesPayloadLimitsWithAMDX")) {
            @compileError("Decoration.NodeSharesPayloadLimitsWithAMDX requires parameters; use Decoration.nodeSharesPayloadLimitsWithAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NodeMaxPayloadsAMDX")) {
            @compileError("Decoration.NodeMaxPayloadsAMDX requires parameters; use Decoration.nodeMaxPayloadsAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "TrackFinishWritingAMDX")) {
            return .{ .value = .TrackFinishWritingAMDX };
        }
        if (comptime std.mem.eql(u8, name, "PayloadNodeNameAMDX")) {
            @compileError("Decoration.PayloadNodeNameAMDX requires parameters; use Decoration.payloadNodeNameAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PayloadNodeBaseIndexAMDX")) {
            @compileError("Decoration.PayloadNodeBaseIndexAMDX requires parameters; use Decoration.payloadNodeBaseIndexAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PayloadNodeSparseArrayAMDX")) {
            return .{ .value = .PayloadNodeSparseArrayAMDX };
        }
        if (comptime std.mem.eql(u8, name, "PayloadNodeArraySizeAMDX")) {
            @compileError("Decoration.PayloadNodeArraySizeAMDX requires parameters; use Decoration.payloadNodeArraySizeAMDX(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PayloadDispatchIndirectAMDX")) {
            return .{ .value = .PayloadDispatchIndirectAMDX };
        }
        if (comptime std.mem.eql(u8, name, "ArrayStrideIdEXT")) {
            @compileError("Decoration.ArrayStrideIdEXT requires parameters; use Decoration.arrayStrideIdEXT(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "OffsetIdEXT")) {
            @compileError("Decoration.OffsetIdEXT requires parameters; use Decoration.offsetIdEXT(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "UTFEncodedKHR")) {
            return .{ .value = .UTFEncodedKHR };
        }
        if (comptime std.mem.eql(u8, name, "OverrideCoverageNV")) {
            return .{ .value = .OverrideCoverageNV };
        }
        if (comptime std.mem.eql(u8, name, "PassthroughNV")) {
            return .{ .value = .PassthroughNV };
        }
        if (comptime std.mem.eql(u8, name, "ViewportRelativeNV")) {
            return .{ .value = .ViewportRelativeNV };
        }
        if (comptime std.mem.eql(u8, name, "SecondaryViewportRelativeNV")) {
            @compileError("Decoration.SecondaryViewportRelativeNV requires parameters; use Decoration.secondaryViewportRelativeNV(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PerPrimitiveEXT")) {
            return .{ .value = .PerPrimitiveEXT };
        }
        if (comptime std.mem.eql(u8, name, "PerViewNV")) {
            return .{ .value = .PerViewNV };
        }
        if (comptime std.mem.eql(u8, name, "PerTaskNV")) {
            return .{ .value = .PerTaskNV };
        }
        if (comptime std.mem.eql(u8, name, "PerVertexKHR")) {
            return .{ .value = .PerVertexKHR };
        }
        if (comptime std.mem.eql(u8, name, "NonUniform")) {
            return .{ .value = .NonUniform };
        }
        if (comptime std.mem.eql(u8, name, "RestrictPointer")) {
            return .{ .value = .RestrictPointer };
        }
        if (comptime std.mem.eql(u8, name, "AliasedPointer")) {
            return .{ .value = .AliasedPointer };
        }
        if (comptime std.mem.eql(u8, name, "MemberOffsetNV")) {
            @compileError("Decoration.MemberOffsetNV requires parameters; use Decoration.memberOffsetNV(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "HitObjectShaderRecordBufferNV")) {
            return .{ .value = .HitObjectShaderRecordBufferNV };
        }
        if (comptime std.mem.eql(u8, name, "HitObjectShaderRecordBufferEXT")) {
            return .{ .value = .HitObjectShaderRecordBufferEXT };
        }
        if (comptime std.mem.eql(u8, name, "BankNV")) {
            @compileError("Decoration.BankNV requires parameters; use Decoration.bankNV(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "BindlessSamplerNV")) {
            return .{ .value = .BindlessSamplerNV };
        }
        if (comptime std.mem.eql(u8, name, "BindlessImageNV")) {
            return .{ .value = .BindlessImageNV };
        }
        if (comptime std.mem.eql(u8, name, "BoundSamplerNV")) {
            return .{ .value = .BoundSamplerNV };
        }
        if (comptime std.mem.eql(u8, name, "BoundImageNV")) {
            return .{ .value = .BoundImageNV };
        }
        if (comptime std.mem.eql(u8, name, "CooperativeMatrixTransposeEXT")) {
            return .{ .value = .CooperativeMatrixTransposeEXT };
        }
        if (comptime std.mem.eql(u8, name, "SIMTCallINTEL")) {
            @compileError("Decoration.SIMTCallINTEL requires parameters; use Decoration.simtcallINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ReferencedIndirectlyINTEL")) {
            return .{ .value = .ReferencedIndirectlyINTEL };
        }
        if (comptime std.mem.eql(u8, name, "ClobberINTEL")) {
            @compileError("Decoration.ClobberINTEL requires parameters; use Decoration.clobberINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SideEffectsINTEL")) {
            return .{ .value = .SideEffectsINTEL };
        }
        if (comptime std.mem.eql(u8, name, "VectorComputeVariableINTEL")) {
            return .{ .value = .VectorComputeVariableINTEL };
        }
        if (comptime std.mem.eql(u8, name, "FuncParamIOKindINTEL")) {
            @compileError("Decoration.FuncParamIOKindINTEL requires parameters; use Decoration.funcParamIOKindINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "VectorComputeFunctionINTEL")) {
            return .{ .value = .VectorComputeFunctionINTEL };
        }
        if (comptime std.mem.eql(u8, name, "StackCallINTEL")) {
            return .{ .value = .StackCallINTEL };
        }
        if (comptime std.mem.eql(u8, name, "GlobalVariableOffsetINTEL")) {
            @compileError("Decoration.GlobalVariableOffsetINTEL requires parameters; use Decoration.globalVariableOffsetINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "CounterBuffer")) {
            @compileError("Decoration.CounterBuffer requires parameters; use Decoration.counterBuffer(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "UserSemantic")) {
            @compileError("Decoration.UserSemantic requires parameters; use Decoration.userSemantic(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "UserTypeGOOGLE")) {
            @compileError("Decoration.UserTypeGOOGLE requires parameters; use Decoration.userTypeGOOGLE(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FunctionRoundingModeINTEL")) {
            @compileError("Decoration.FunctionRoundingModeINTEL requires parameters; use Decoration.functionRoundingModeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FunctionDenormModeINTEL")) {
            @compileError("Decoration.FunctionDenormModeINTEL requires parameters; use Decoration.functionDenormModeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "RegisterALTERA")) {
            return .{ .value = .RegisterALTERA };
        }
        if (comptime std.mem.eql(u8, name, "MemoryALTERA")) {
            @compileError("Decoration.MemoryALTERA requires parameters; use Decoration.memoryALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NumbanksALTERA")) {
            @compileError("Decoration.NumbanksALTERA requires parameters; use Decoration.numbanksALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "BankwidthALTERA")) {
            @compileError("Decoration.BankwidthALTERA requires parameters; use Decoration.bankwidthALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxPrivateCopiesALTERA")) {
            @compileError("Decoration.MaxPrivateCopiesALTERA requires parameters; use Decoration.maxPrivateCopiesALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SinglepumpALTERA")) {
            return .{ .value = .SinglepumpALTERA };
        }
        if (comptime std.mem.eql(u8, name, "DoublepumpALTERA")) {
            return .{ .value = .DoublepumpALTERA };
        }
        if (comptime std.mem.eql(u8, name, "MaxReplicatesALTERA")) {
            @compileError("Decoration.MaxReplicatesALTERA requires parameters; use Decoration.maxReplicatesALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SimpleDualPortALTERA")) {
            return .{ .value = .SimpleDualPortALTERA };
        }
        if (comptime std.mem.eql(u8, name, "MergeALTERA")) {
            @compileError("Decoration.MergeALTERA requires parameters; use Decoration.mergeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "BankBitsALTERA")) {
            @compileError("Decoration.BankBitsALTERA requires parameters; use Decoration.bankBitsALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ForcePow2DepthALTERA")) {
            @compileError("Decoration.ForcePow2DepthALTERA requires parameters; use Decoration.forcePow2DepthALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StridesizeALTERA")) {
            @compileError("Decoration.StridesizeALTERA requires parameters; use Decoration.stridesizeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "WordsizeALTERA")) {
            @compileError("Decoration.WordsizeALTERA requires parameters; use Decoration.wordsizeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "TrueDualPortALTERA")) {
            return .{ .value = .TrueDualPortALTERA };
        }
        if (comptime std.mem.eql(u8, name, "BurstCoalesceALTERA")) {
            return .{ .value = .BurstCoalesceALTERA };
        }
        if (comptime std.mem.eql(u8, name, "CacheSizeALTERA")) {
            @compileError("Decoration.CacheSizeALTERA requires parameters; use Decoration.cacheSizeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DontStaticallyCoalesceALTERA")) {
            return .{ .value = .DontStaticallyCoalesceALTERA };
        }
        if (comptime std.mem.eql(u8, name, "PrefetchALTERA")) {
            @compileError("Decoration.PrefetchALTERA requires parameters; use Decoration.prefetchALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StallEnableALTERA")) {
            return .{ .value = .StallEnableALTERA };
        }
        if (comptime std.mem.eql(u8, name, "FuseLoopsInFunctionALTERA")) {
            return .{ .value = .FuseLoopsInFunctionALTERA };
        }
        if (comptime std.mem.eql(u8, name, "MathOpDSPModeALTERA")) {
            @compileError("Decoration.MathOpDSPModeALTERA requires parameters; use Decoration.mathOpDSPModeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "AliasScopeINTEL")) {
            @compileError("Decoration.AliasScopeINTEL requires parameters; use Decoration.aliasScopeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NoAliasINTEL")) {
            @compileError("Decoration.NoAliasINTEL requires parameters; use Decoration.noAliasINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "InitiationIntervalALTERA")) {
            @compileError("Decoration.InitiationIntervalALTERA requires parameters; use Decoration.initiationIntervalALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MaxConcurrencyALTERA")) {
            @compileError("Decoration.MaxConcurrencyALTERA requires parameters; use Decoration.maxConcurrencyALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "PipelineEnableALTERA")) {
            @compileError("Decoration.PipelineEnableALTERA requires parameters; use Decoration.pipelineEnableALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "BufferLocationALTERA")) {
            @compileError("Decoration.BufferLocationALTERA requires parameters; use Decoration.bufferLocationALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "IOPipeStorageALTERA")) {
            @compileError("Decoration.IOPipeStorageALTERA requires parameters; use Decoration.iopipeStorageALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "FunctionFloatingPointModeINTEL")) {
            @compileError("Decoration.FunctionFloatingPointModeINTEL requires parameters; use Decoration.functionFloatingPointModeINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "SingleElementVectorINTEL")) {
            return .{ .value = .SingleElementVectorINTEL };
        }
        if (comptime std.mem.eql(u8, name, "VectorComputeCallableFunctionINTEL")) {
            return .{ .value = .VectorComputeCallableFunctionINTEL };
        }
        if (comptime std.mem.eql(u8, name, "MediaBlockIOINTEL")) {
            return .{ .value = .MediaBlockIOINTEL };
        }
        if (comptime std.mem.eql(u8, name, "StallFreeALTERA")) {
            return .{ .value = .StallFreeALTERA };
        }
        if (comptime std.mem.eql(u8, name, "FPMaxErrorDecorationINTEL")) {
            @compileError("Decoration.FPMaxErrorDecorationINTEL requires parameters; use Decoration.fpmaxErrorDecorationINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LatencyControlLabelALTERA")) {
            @compileError("Decoration.LatencyControlLabelALTERA requires parameters; use Decoration.latencyControlLabelALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "LatencyControlConstraintALTERA")) {
            @compileError("Decoration.LatencyControlConstraintALTERA requires parameters; use Decoration.latencyControlConstraintALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ConduitKernelArgumentALTERA")) {
            return .{ .value = .ConduitKernelArgumentALTERA };
        }
        if (comptime std.mem.eql(u8, name, "RegisterMapKernelArgumentALTERA")) {
            return .{ .value = .RegisterMapKernelArgumentALTERA };
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceAddressWidthALTERA")) {
            @compileError("Decoration.MMHostInterfaceAddressWidthALTERA requires parameters; use Decoration.mmhostInterfaceAddressWidthALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceDataWidthALTERA")) {
            @compileError("Decoration.MMHostInterfaceDataWidthALTERA requires parameters; use Decoration.mmhostInterfaceDataWidthALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceLatencyALTERA")) {
            @compileError("Decoration.MMHostInterfaceLatencyALTERA requires parameters; use Decoration.mmhostInterfaceLatencyALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceReadWriteModeALTERA")) {
            @compileError("Decoration.MMHostInterfaceReadWriteModeALTERA requires parameters; use Decoration.mmhostInterfaceReadWriteModeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceMaxBurstALTERA")) {
            @compileError("Decoration.MMHostInterfaceMaxBurstALTERA requires parameters; use Decoration.mmhostInterfaceMaxBurstALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MMHostInterfaceWaitRequestALTERA")) {
            @compileError("Decoration.MMHostInterfaceWaitRequestALTERA requires parameters; use Decoration.mmhostInterfaceWaitRequestALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "StableKernelArgumentALTERA")) {
            return .{ .value = .StableKernelArgumentALTERA };
        }
        if (comptime std.mem.eql(u8, name, "HostAccessINTEL")) {
            @compileError("Decoration.HostAccessINTEL requires parameters; use Decoration.hostAccessINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "InitModeALTERA")) {
            @compileError("Decoration.InitModeALTERA requires parameters; use Decoration.initModeALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ImplementInRegisterMapALTERA")) {
            @compileError("Decoration.ImplementInRegisterMapALTERA requires parameters; use Decoration.implementInRegisterMapALTERA(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "ConditionalINTEL")) {
            @compileError("Decoration.ConditionalINTEL requires parameters; use Decoration.conditionalINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "CacheControlLoadINTEL")) {
            @compileError("Decoration.CacheControlLoadINTEL requires parameters; use Decoration.cacheControlLoadINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "CacheControlStoreINTEL")) {
            @compileError("Decoration.CacheControlStoreINTEL requires parameters; use Decoration.cacheControlStoreINTEL(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "IntrinsicSAMSUNG")) {
            @compileError("Decoration.IntrinsicSAMSUNG requires parameters; use Decoration.intrinsicSAMSUNG(...) instead");
        }
        @compileError("Unknown Decoration enumerant: " ++ name);
    }

    /// Constructs the `SpecId` enumerant.
    pub inline fn specId(specialization_constant_id_value: u32) @This() {
        var self: @This() = .{ .value = .SpecId };
        self.params[self.param_count] = .{ .literal = @intCast(specialization_constant_id_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ArrayStride` enumerant.
    pub inline fn arrayStride(array_stride_value: u32) @This() {
        var self: @This() = .{ .value = .ArrayStride };
        self.params[self.param_count] = .{ .literal = @intCast(array_stride_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MatrixStride` enumerant.
    pub inline fn matrixStride(matrix_stride_value: u32) @This() {
        var self: @This() = .{ .value = .MatrixStride };
        self.params[self.param_count] = .{ .literal = @intCast(matrix_stride_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `BuiltIn` enumerant.
    pub inline fn builtIn(built_in_value: BuiltIn) @This() {
        var self: @This() = .{ .value = .BuiltIn };
        self.params[self.param_count] = .{ .literal = @backingInt(built_in_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `UniformId` enumerant.
    pub inline fn uniformId(execution_value: anytype) @This() {
        var self: @This() = .{ .value = .UniformId };
        self.params[self.param_count] = .{ .id = builders.id(execution_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Stream` enumerant.
    pub inline fn stream(stream_number_value: u32) @This() {
        var self: @This() = .{ .value = .Stream };
        self.params[self.param_count] = .{ .literal = @intCast(stream_number_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Location` enumerant.
    pub inline fn location(location_value: u32) @This() {
        var self: @This() = .{ .value = .Location };
        self.params[self.param_count] = .{ .literal = @intCast(location_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Component` enumerant.
    pub inline fn component(component_value: u32) @This() {
        var self: @This() = .{ .value = .Component };
        self.params[self.param_count] = .{ .literal = @intCast(component_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Index` enumerant.
    pub inline fn index(index_value: u32) @This() {
        var self: @This() = .{ .value = .Index };
        self.params[self.param_count] = .{ .literal = @intCast(index_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Binding` enumerant.
    pub inline fn binding(binding_point_value: u32) @This() {
        var self: @This() = .{ .value = .Binding };
        self.params[self.param_count] = .{ .literal = @intCast(binding_point_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DescriptorSet` enumerant.
    pub inline fn descriptorSet(descriptor_set_value: u32) @This() {
        var self: @This() = .{ .value = .DescriptorSet };
        self.params[self.param_count] = .{ .literal = @intCast(descriptor_set_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Offset` enumerant.
    pub inline fn offset(byte_offset_value: u32) @This() {
        var self: @This() = .{ .value = .Offset };
        self.params[self.param_count] = .{ .literal = @intCast(byte_offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `XfbBuffer` enumerant.
    pub inline fn xfbBuffer(xfb_buffer_number_value: u32) @This() {
        var self: @This() = .{ .value = .XfbBuffer };
        self.params[self.param_count] = .{ .literal = @intCast(xfb_buffer_number_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `XfbStride` enumerant.
    pub inline fn xfbStride(xfb_stride_value: u32) @This() {
        var self: @This() = .{ .value = .XfbStride };
        self.params[self.param_count] = .{ .literal = @intCast(xfb_stride_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FuncParamAttr` enumerant.
    pub inline fn funcParamAttr(function_parameter_attribute_value: FunctionParameterAttribute) @This() {
        var self: @This() = .{ .value = .FuncParamAttr };
        self.params[self.param_count] = .{ .literal = @backingInt(function_parameter_attribute_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FPRoundingMode` enumerant.
    pub inline fn fproundingMode(floating_point_rounding_mode_value: FPRoundingMode) @This() {
        var self: @This() = .{ .value = .FPRoundingMode };
        self.params[self.param_count] = .{ .literal = @backingInt(floating_point_rounding_mode_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FPFastMathMode` enumerant.
    pub inline fn fpfastMathMode(fast_math_mode_value: FPFastMathMode) @This() {
        var self: @This() = .{ .value = .FPFastMathMode };
        self.params[self.param_count] = .{ .literal = fast_math_mode_value.mask };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LinkageAttributes` enumerant.
    pub inline fn linkageAttributes(name_value: []const u8, linkage_type_value_2: LinkageType) @This() {
        var self: @This() = .{ .value = .LinkageAttributes };
        self.params[self.param_count] = .{ .string = name_value };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(linkage_type_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `InputAttachmentIndex` enumerant.
    pub inline fn inputAttachmentIndex(attachment_index_value: u32) @This() {
        var self: @This() = .{ .value = .InputAttachmentIndex };
        self.params[self.param_count] = .{ .literal = @intCast(attachment_index_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `Alignment` enumerant.
    pub inline fn alignment(alignment_value: u32) @This() {
        var self: @This() = .{ .value = .Alignment };
        self.params[self.param_count] = .{ .literal = @intCast(alignment_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxByteOffset` enumerant.
    pub inline fn maxByteOffset(max_byte_offset_value: u32) @This() {
        var self: @This() = .{ .value = .MaxByteOffset };
        self.params[self.param_count] = .{ .literal = @intCast(max_byte_offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `AlignmentId` enumerant.
    pub inline fn alignmentId(alignment_value: anytype) @This() {
        var self: @This() = .{ .value = .AlignmentId };
        self.params[self.param_count] = .{ .id = builders.id(alignment_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxByteOffsetId` enumerant.
    pub inline fn maxByteOffsetId(max_byte_offset_value: anytype) @This() {
        var self: @This() = .{ .value = .MaxByteOffsetId };
        self.params[self.param_count] = .{ .id = builders.id(max_byte_offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NodeSharesPayloadLimitsWithAMDX` enumerant.
    pub inline fn nodeSharesPayloadLimitsWithAMDX(payload_type_value: anytype) @This() {
        var self: @This() = .{ .value = .NodeSharesPayloadLimitsWithAMDX };
        self.params[self.param_count] = .{ .id = builders.id(payload_type_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NodeMaxPayloadsAMDX` enumerant.
    pub inline fn nodeMaxPayloadsAMDX(max_number_of_payloads_value: anytype) @This() {
        var self: @This() = .{ .value = .NodeMaxPayloadsAMDX };
        self.params[self.param_count] = .{ .id = builders.id(max_number_of_payloads_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PayloadNodeNameAMDX` enumerant.
    pub inline fn payloadNodeNameAMDX(node_name_value: anytype) @This() {
        var self: @This() = .{ .value = .PayloadNodeNameAMDX };
        self.params[self.param_count] = .{ .id = builders.id(node_name_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PayloadNodeBaseIndexAMDX` enumerant.
    pub inline fn payloadNodeBaseIndexAMDX(base_index_value: anytype) @This() {
        var self: @This() = .{ .value = .PayloadNodeBaseIndexAMDX };
        self.params[self.param_count] = .{ .id = builders.id(base_index_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PayloadNodeArraySizeAMDX` enumerant.
    pub inline fn payloadNodeArraySizeAMDX(array_size_value: anytype) @This() {
        var self: @This() = .{ .value = .PayloadNodeArraySizeAMDX };
        self.params[self.param_count] = .{ .id = builders.id(array_size_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ArrayStrideIdEXT` enumerant.
    pub inline fn arrayStrideIdEXT(array_stride_value: anytype) @This() {
        var self: @This() = .{ .value = .ArrayStrideIdEXT };
        self.params[self.param_count] = .{ .id = builders.id(array_stride_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `OffsetIdEXT` enumerant.
    pub inline fn offsetIdEXT(byte_offset_value: anytype) @This() {
        var self: @This() = .{ .value = .OffsetIdEXT };
        self.params[self.param_count] = .{ .id = builders.id(byte_offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SecondaryViewportRelativeNV` enumerant.
    pub inline fn secondaryViewportRelativeNV(offset_value: u32) @This() {
        var self: @This() = .{ .value = .SecondaryViewportRelativeNV };
        self.params[self.param_count] = .{ .literal = @intCast(offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MemberOffsetNV` enumerant.
    pub inline fn memberOffsetNV(member_offset_value: u32) @This() {
        var self: @This() = .{ .value = .MemberOffsetNV };
        self.params[self.param_count] = .{ .literal = @intCast(member_offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `BankNV` enumerant.
    pub inline fn bankNV(bank_value: u32) @This() {
        var self: @This() = .{ .value = .BankNV };
        self.params[self.param_count] = .{ .literal = @intCast(bank_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `SIMTCallINTEL` enumerant.
    pub inline fn simtcallINTEL(n_value: u32) @This() {
        var self: @This() = .{ .value = .SIMTCallINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(n_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ClobberINTEL` enumerant.
    pub inline fn clobberINTEL(register_value: []const u8) @This() {
        var self: @This() = .{ .value = .ClobberINTEL };
        self.params[self.param_count] = .{ .string = register_value };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FuncParamIOKindINTEL` enumerant.
    pub inline fn funcParamIOKindINTEL(kind_value: u32) @This() {
        var self: @This() = .{ .value = .FuncParamIOKindINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(kind_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `GlobalVariableOffsetINTEL` enumerant.
    pub inline fn globalVariableOffsetINTEL(offset_value: u32) @This() {
        var self: @This() = .{ .value = .GlobalVariableOffsetINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(offset_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `CounterBuffer` enumerant.
    pub inline fn counterBuffer(counter_buffer_value: anytype) @This() {
        var self: @This() = .{ .value = .CounterBuffer };
        self.params[self.param_count] = .{ .id = builders.id(counter_buffer_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `UserSemantic` enumerant.
    pub inline fn userSemantic(semantic_value: []const u8) @This() {
        var self: @This() = .{ .value = .UserSemantic };
        self.params[self.param_count] = .{ .string = semantic_value };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `UserTypeGOOGLE` enumerant.
    pub inline fn userTypeGOOGLE(user_type_value: []const u8) @This() {
        var self: @This() = .{ .value = .UserTypeGOOGLE };
        self.params[self.param_count] = .{ .string = user_type_value };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FunctionRoundingModeINTEL` enumerant.
    pub inline fn functionRoundingModeINTEL(target_width_value: u32, fp_rounding_mode_value_2: FPRoundingMode) @This() {
        var self: @This() = .{ .value = .FunctionRoundingModeINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(fp_rounding_mode_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FunctionDenormModeINTEL` enumerant.
    pub inline fn functionDenormModeINTEL(target_width_value: u32, fp_denorm_mode_value_2: FPDenormMode) @This() {
        var self: @This() = .{ .value = .FunctionDenormModeINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(fp_denorm_mode_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MemoryALTERA` enumerant.
    pub inline fn memoryALTERA(memory_type_value: []const u8) @This() {
        var self: @This() = .{ .value = .MemoryALTERA };
        self.params[self.param_count] = .{ .string = memory_type_value };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NumbanksALTERA` enumerant.
    pub inline fn numbanksALTERA(banks_value: u32) @This() {
        var self: @This() = .{ .value = .NumbanksALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(banks_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `BankwidthALTERA` enumerant.
    pub inline fn bankwidthALTERA(bank_width_value: u32) @This() {
        var self: @This() = .{ .value = .BankwidthALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(bank_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxPrivateCopiesALTERA` enumerant.
    pub inline fn maxPrivateCopiesALTERA(maximum_copies_value: u32) @This() {
        var self: @This() = .{ .value = .MaxPrivateCopiesALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(maximum_copies_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxReplicatesALTERA` enumerant.
    pub inline fn maxReplicatesALTERA(maximum_replicates_value: u32) @This() {
        var self: @This() = .{ .value = .MaxReplicatesALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(maximum_replicates_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MergeALTERA` enumerant.
    pub inline fn mergeALTERA(merge_key_value: []const u8, merge_type_value_2: []const u8) @This() {
        var self: @This() = .{ .value = .MergeALTERA };
        self.params[self.param_count] = .{ .string = merge_key_value };
        self.param_count += 1;
        self.params[self.param_count] = .{ .string = merge_type_value_2 };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `BankBitsALTERA` enumerant.
    pub inline fn bankBitsALTERA(bank_bits_value: u32) @This() {
        var self: @This() = .{ .value = .BankBitsALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(bank_bits_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ForcePow2DepthALTERA` enumerant.
    pub inline fn forcePow2DepthALTERA(force_key_value: u32) @This() {
        var self: @This() = .{ .value = .ForcePow2DepthALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(force_key_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `StridesizeALTERA` enumerant.
    pub inline fn stridesizeALTERA(stride_size_value: u32) @This() {
        var self: @This() = .{ .value = .StridesizeALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(stride_size_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `WordsizeALTERA` enumerant.
    pub inline fn wordsizeALTERA(word_size_value: u32) @This() {
        var self: @This() = .{ .value = .WordsizeALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(word_size_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `CacheSizeALTERA` enumerant.
    pub inline fn cacheSizeALTERA(cache_size_in_bytes_value: u32) @This() {
        var self: @This() = .{ .value = .CacheSizeALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(cache_size_in_bytes_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PrefetchALTERA` enumerant.
    pub inline fn prefetchALTERA(prefetcher_size_in_bytes_value: u32) @This() {
        var self: @This() = .{ .value = .PrefetchALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(prefetcher_size_in_bytes_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MathOpDSPModeALTERA` enumerant.
    pub inline fn mathOpDSPModeALTERA(mode_value: u32, propagate_value_2: u32) @This() {
        var self: @This() = .{ .value = .MathOpDSPModeALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(mode_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(propagate_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `AliasScopeINTEL` enumerant.
    pub inline fn aliasScopeINTEL(aliasing_scopes_list_value: anytype) @This() {
        var self: @This() = .{ .value = .AliasScopeINTEL };
        self.params[self.param_count] = .{ .id = builders.id(aliasing_scopes_list_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `NoAliasINTEL` enumerant.
    pub inline fn noAliasINTEL(aliasing_scopes_list_value: anytype) @This() {
        var self: @This() = .{ .value = .NoAliasINTEL };
        self.params[self.param_count] = .{ .id = builders.id(aliasing_scopes_list_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `InitiationIntervalALTERA` enumerant.
    pub inline fn initiationIntervalALTERA(cycles_value: u32) @This() {
        var self: @This() = .{ .value = .InitiationIntervalALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(cycles_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MaxConcurrencyALTERA` enumerant.
    pub inline fn maxConcurrencyALTERA(invocations_value: u32) @This() {
        var self: @This() = .{ .value = .MaxConcurrencyALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(invocations_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `PipelineEnableALTERA` enumerant.
    pub inline fn pipelineEnableALTERA(enable_value: u32) @This() {
        var self: @This() = .{ .value = .PipelineEnableALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(enable_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `BufferLocationALTERA` enumerant.
    pub inline fn bufferLocationALTERA(buffer_location_id_value: u32) @This() {
        var self: @This() = .{ .value = .BufferLocationALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(buffer_location_id_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `IOPipeStorageALTERA` enumerant.
    pub inline fn iopipeStorageALTERA(io_pipe_id_value: u32) @This() {
        var self: @This() = .{ .value = .IOPipeStorageALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(io_pipe_id_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FunctionFloatingPointModeINTEL` enumerant.
    pub inline fn functionFloatingPointModeINTEL(target_width_value: u32, fp_operation_mode_value_2: FPOperationMode) @This() {
        var self: @This() = .{ .value = .FunctionFloatingPointModeINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(target_width_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(fp_operation_mode_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `FPMaxErrorDecorationINTEL` enumerant.
    pub inline fn fpmaxErrorDecorationINTEL(max_error_value: f32) @This() {
        var self: @This() = .{ .value = .FPMaxErrorDecorationINTEL };
        self.params[self.param_count] = .{ .float = max_error_value };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LatencyControlLabelALTERA` enumerant.
    pub inline fn latencyControlLabelALTERA(latency_label_value: u32) @This() {
        var self: @This() = .{ .value = .LatencyControlLabelALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(latency_label_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `LatencyControlConstraintALTERA` enumerant.
    pub inline fn latencyControlConstraintALTERA(relative_to_value: u32, control_type_value_2: u32, relative_cycle_value_3: u32) @This() {
        var self: @This() = .{ .value = .LatencyControlConstraintALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(relative_to_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(control_type_value_2) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @intCast(relative_cycle_value_3) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceAddressWidthALTERA` enumerant.
    pub inline fn mmhostInterfaceAddressWidthALTERA(address_width_value: u32) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceAddressWidthALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(address_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceDataWidthALTERA` enumerant.
    pub inline fn mmhostInterfaceDataWidthALTERA(data_width_value: u32) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceDataWidthALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(data_width_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceLatencyALTERA` enumerant.
    pub inline fn mmhostInterfaceLatencyALTERA(latency_value: u32) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceLatencyALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(latency_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceReadWriteModeALTERA` enumerant.
    pub inline fn mmhostInterfaceReadWriteModeALTERA(read_write_mode_value: AccessQualifier) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceReadWriteModeALTERA };
        self.params[self.param_count] = .{ .literal = @backingInt(read_write_mode_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceMaxBurstALTERA` enumerant.
    pub inline fn mmhostInterfaceMaxBurstALTERA(max_burst_count_value: u32) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceMaxBurstALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(max_burst_count_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MMHostInterfaceWaitRequestALTERA` enumerant.
    pub inline fn mmhostInterfaceWaitRequestALTERA(waitrequest_value: u32) @This() {
        var self: @This() = .{ .value = .MMHostInterfaceWaitRequestALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(waitrequest_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `HostAccessINTEL` enumerant.
    pub inline fn hostAccessINTEL(access_value: HostAccessQualifier, name_value_2: []const u8) @This() {
        var self: @This() = .{ .value = .HostAccessINTEL };
        self.params[self.param_count] = .{ .literal = @backingInt(access_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .string = name_value_2 };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `InitModeALTERA` enumerant.
    pub inline fn initModeALTERA(trigger_value: InitializationModeQualifier) @This() {
        var self: @This() = .{ .value = .InitModeALTERA };
        self.params[self.param_count] = .{ .literal = @backingInt(trigger_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ImplementInRegisterMapALTERA` enumerant.
    pub inline fn implementInRegisterMapALTERA(value_value: u32) @This() {
        var self: @This() = .{ .value = .ImplementInRegisterMapALTERA };
        self.params[self.param_count] = .{ .literal = @intCast(value_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `ConditionalINTEL` enumerant.
    pub inline fn conditionalINTEL(condition_value: anytype) @This() {
        var self: @This() = .{ .value = .ConditionalINTEL };
        self.params[self.param_count] = .{ .id = builders.id(condition_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `CacheControlLoadINTEL` enumerant.
    pub inline fn cacheControlLoadINTEL(cache_level_value: u32, cache_control_value_2: LoadCacheControl) @This() {
        var self: @This() = .{ .value = .CacheControlLoadINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(cache_level_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(cache_control_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `CacheControlStoreINTEL` enumerant.
    pub inline fn cacheControlStoreINTEL(cache_level_value: u32, cache_control_value_2: StoreCacheControl) @This() {
        var self: @This() = .{ .value = .CacheControlStoreINTEL };
        self.params[self.param_count] = .{ .literal = @intCast(cache_level_value) };
        self.param_count += 1;
        self.params[self.param_count] = .{ .literal = @backingInt(cache_control_value_2) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `IntrinsicSAMSUNG` enumerant.
    pub inline fn intrinsicSAMSUNG(intrinsic_id_value: u32) @This() {
        var self: @This() = .{ .value = .IntrinsicSAMSUNG };
        self.params[self.param_count] = .{ .literal = @intCast(intrinsic_id_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`Decoration`].
pub const decoration_flags = [_]BitFlag{
    .{ .mask = 0, .name = "RelaxedPrecision", .parameters = &.{} },
    .{ .mask = 1, .name = "SpecId", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 2, .name = "Block", .parameters = &.{} },
    .{ .mask = 3, .name = "BufferBlock", .parameters = &.{} },
    .{ .mask = 4, .name = "RowMajor", .parameters = &.{} },
    .{ .mask = 5, .name = "ColMajor", .parameters = &.{} },
    .{ .mask = 6, .name = "ArrayStride", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 7, .name = "MatrixStride", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 8, .name = "GLSLShared", .parameters = &.{} },
    .{ .mask = 9, .name = "GLSLPacked", .parameters = &.{} },
    .{ .mask = 10, .name = "CPacked", .parameters = &.{} },
    .{ .mask = 11, .name = "BuiltIn", .parameters = &.{
        .{ .kind = .value_enum },
    } },
    .{ .mask = 13, .name = "NoPerspective", .parameters = &.{} },
    .{ .mask = 14, .name = "Flat", .parameters = &.{} },
    .{ .mask = 15, .name = "Patch", .parameters = &.{} },
    .{ .mask = 16, .name = "Centroid", .parameters = &.{} },
    .{ .mask = 17, .name = "Sample", .parameters = &.{} },
    .{ .mask = 18, .name = "Invariant", .parameters = &.{} },
    .{ .mask = 19, .name = "Restrict", .parameters = &.{} },
    .{ .mask = 20, .name = "Aliased", .parameters = &.{} },
    .{ .mask = 21, .name = "Volatile", .parameters = &.{} },
    .{ .mask = 22, .name = "Constant", .parameters = &.{} },
    .{ .mask = 23, .name = "Coherent", .parameters = &.{} },
    .{ .mask = 24, .name = "NonWritable", .parameters = &.{} },
    .{ .mask = 25, .name = "NonReadable", .parameters = &.{} },
    .{ .mask = 26, .name = "Uniform", .parameters = &.{} },
    .{ .mask = 27, .name = "UniformId", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 28, .name = "SaturatedConversion", .parameters = &.{} },
    .{ .mask = 29, .name = "Stream", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 30, .name = "Location", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 31, .name = "Component", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 32, .name = "Index", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 33, .name = "Binding", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 34, .name = "DescriptorSet", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 35, .name = "Offset", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 36, .name = "XfbBuffer", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 37, .name = "XfbStride", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 38, .name = "FuncParamAttr", .parameters = &.{
        .{ .kind = .value_enum },
    } },
    .{ .mask = 39, .name = "FPRoundingMode", .parameters = &.{
        .{ .kind = .value_enum },
    } },
    .{ .mask = 40, .name = "FPFastMathMode", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 41, .name = "LinkageAttributes", .parameters = &.{
        .{ .kind = .literal_string },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 42, .name = "NoContraction", .parameters = &.{} },
    .{ .mask = 43, .name = "InputAttachmentIndex", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 44, .name = "Alignment", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 45, .name = "MaxByteOffset", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 46, .name = "AlignmentId", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 47, .name = "MaxByteOffsetId", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 4216, .name = "SaturatedToLargestFloat8NormalConversionEXT", .parameters = &.{} },
    .{ .mask = 4469, .name = "NoSignedWrap", .parameters = &.{} },
    .{ .mask = 4470, .name = "NoUnsignedWrap", .parameters = &.{} },
    .{ .mask = 4487, .name = "WeightTextureQCOM", .parameters = &.{} },
    .{ .mask = 4488, .name = "BlockMatchTextureQCOM", .parameters = &.{} },
    .{ .mask = 4499, .name = "BlockMatchSamplerQCOM", .parameters = &.{} },
    .{ .mask = 4999, .name = "ExplicitInterpAMD", .parameters = &.{} },
    .{ .mask = 5019, .name = "NodeSharesPayloadLimitsWithAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5020, .name = "NodeMaxPayloadsAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5078, .name = "TrackFinishWritingAMDX", .parameters = &.{} },
    .{ .mask = 5091, .name = "PayloadNodeNameAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5098, .name = "PayloadNodeBaseIndexAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5099, .name = "PayloadNodeSparseArrayAMDX", .parameters = &.{} },
    .{ .mask = 5100, .name = "PayloadNodeArraySizeAMDX", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5105, .name = "PayloadDispatchIndirectAMDX", .parameters = &.{} },
    .{ .mask = 5124, .name = "ArrayStrideIdEXT", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5125, .name = "OffsetIdEXT", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5145, .name = "UTFEncodedKHR", .parameters = &.{} },
    .{ .mask = 5248, .name = "OverrideCoverageNV", .parameters = &.{} },
    .{ .mask = 5250, .name = "PassthroughNV", .parameters = &.{} },
    .{ .mask = 5252, .name = "ViewportRelativeNV", .parameters = &.{} },
    .{ .mask = 5256, .name = "SecondaryViewportRelativeNV", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5271, .name = "PerPrimitiveEXT", .parameters = &.{} },
    .{ .mask = 5272, .name = "PerViewNV", .parameters = &.{} },
    .{ .mask = 5273, .name = "PerTaskNV", .parameters = &.{} },
    .{ .mask = 5285, .name = "PerVertexKHR", .parameters = &.{} },
    .{ .mask = 5300, .name = "NonUniform", .parameters = &.{} },
    .{ .mask = 5355, .name = "RestrictPointer", .parameters = &.{} },
    .{ .mask = 5356, .name = "AliasedPointer", .parameters = &.{} },
    .{ .mask = 5358, .name = "MemberOffsetNV", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5386, .name = "HitObjectShaderRecordBufferNV", .parameters = &.{} },
    .{ .mask = 5389, .name = "HitObjectShaderRecordBufferEXT", .parameters = &.{} },
    .{ .mask = 5397, .name = "BankNV", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5398, .name = "BindlessSamplerNV", .parameters = &.{} },
    .{ .mask = 5399, .name = "BindlessImageNV", .parameters = &.{} },
    .{ .mask = 5400, .name = "BoundSamplerNV", .parameters = &.{} },
    .{ .mask = 5401, .name = "BoundImageNV", .parameters = &.{} },
    .{ .mask = 5440, .name = "CooperativeMatrixTransposeEXT", .parameters = &.{} },
    .{ .mask = 5599, .name = "SIMTCallINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5602, .name = "ReferencedIndirectlyINTEL", .parameters = &.{} },
    .{ .mask = 5607, .name = "ClobberINTEL", .parameters = &.{
        .{ .kind = .literal_string },
    } },
    .{ .mask = 5608, .name = "SideEffectsINTEL", .parameters = &.{} },
    .{ .mask = 5624, .name = "VectorComputeVariableINTEL", .parameters = &.{} },
    .{ .mask = 5625, .name = "FuncParamIOKindINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5626, .name = "VectorComputeFunctionINTEL", .parameters = &.{} },
    .{ .mask = 5627, .name = "StackCallINTEL", .parameters = &.{} },
    .{ .mask = 5628, .name = "GlobalVariableOffsetINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5634, .name = "CounterBuffer", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5635, .name = "UserSemantic", .parameters = &.{
        .{ .kind = .literal_string },
    } },
    .{ .mask = 5636, .name = "UserTypeGOOGLE", .parameters = &.{
        .{ .kind = .literal_string },
    } },
    .{ .mask = 5822, .name = "FunctionRoundingModeINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 5823, .name = "FunctionDenormModeINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 5825, .name = "RegisterALTERA", .parameters = &.{} },
    .{ .mask = 5826, .name = "MemoryALTERA", .parameters = &.{
        .{ .kind = .literal_string },
    } },
    .{ .mask = 5827, .name = "NumbanksALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5828, .name = "BankwidthALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5829, .name = "MaxPrivateCopiesALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5830, .name = "SinglepumpALTERA", .parameters = &.{} },
    .{ .mask = 5831, .name = "DoublepumpALTERA", .parameters = &.{} },
    .{ .mask = 5832, .name = "MaxReplicatesALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5833, .name = "SimpleDualPortALTERA", .parameters = &.{} },
    .{ .mask = 5834, .name = "MergeALTERA", .parameters = &.{
        .{ .kind = .literal_string },
        .{ .kind = .literal_string },
    } },
    .{ .mask = 5835, .name = "BankBitsALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5836, .name = "ForcePow2DepthALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5883, .name = "StridesizeALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5884, .name = "WordsizeALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5885, .name = "TrueDualPortALTERA", .parameters = &.{} },
    .{ .mask = 5899, .name = "BurstCoalesceALTERA", .parameters = &.{} },
    .{ .mask = 5900, .name = "CacheSizeALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5901, .name = "DontStaticallyCoalesceALTERA", .parameters = &.{} },
    .{ .mask = 5902, .name = "PrefetchALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5905, .name = "StallEnableALTERA", .parameters = &.{} },
    .{ .mask = 5907, .name = "FuseLoopsInFunctionALTERA", .parameters = &.{} },
    .{ .mask = 5909, .name = "MathOpDSPModeALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5914, .name = "AliasScopeINTEL", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5915, .name = "NoAliasINTEL", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 5917, .name = "InitiationIntervalALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5918, .name = "MaxConcurrencyALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5919, .name = "PipelineEnableALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5921, .name = "BufferLocationALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 5944, .name = "IOPipeStorageALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6080, .name = "FunctionFloatingPointModeINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 6085, .name = "SingleElementVectorINTEL", .parameters = &.{} },
    .{ .mask = 6087, .name = "VectorComputeCallableFunctionINTEL", .parameters = &.{} },
    .{ .mask = 6140, .name = "MediaBlockIOINTEL", .parameters = &.{} },
    .{ .mask = 6151, .name = "StallFreeALTERA", .parameters = &.{} },
    .{ .mask = 6170, .name = "FPMaxErrorDecorationINTEL", .parameters = &.{
        .{ .kind = .literal_float },
    } },
    .{ .mask = 6172, .name = "LatencyControlLabelALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6173, .name = "LatencyControlConstraintALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6175, .name = "ConduitKernelArgumentALTERA", .parameters = &.{} },
    .{ .mask = 6176, .name = "RegisterMapKernelArgumentALTERA", .parameters = &.{} },
    .{ .mask = 6177, .name = "MMHostInterfaceAddressWidthALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6178, .name = "MMHostInterfaceDataWidthALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6179, .name = "MMHostInterfaceLatencyALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6180, .name = "MMHostInterfaceReadWriteModeALTERA", .parameters = &.{
        .{ .kind = .value_enum },
    } },
    .{ .mask = 6181, .name = "MMHostInterfaceMaxBurstALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6182, .name = "MMHostInterfaceWaitRequestALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6183, .name = "StableKernelArgumentALTERA", .parameters = &.{} },
    .{ .mask = 6188, .name = "HostAccessINTEL", .parameters = &.{
        .{ .kind = .value_enum },
        .{ .kind = .literal_string },
    } },
    .{ .mask = 6190, .name = "InitModeALTERA", .parameters = &.{
        .{ .kind = .value_enum },
    } },
    .{ .mask = 6191, .name = "ImplementInRegisterMapALTERA", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
    .{ .mask = 6247, .name = "ConditionalINTEL", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 6442, .name = "CacheControlLoadINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 6443, .name = "CacheControlStoreINTEL", .parameters = &.{
        .{ .kind = .literal_integer },
        .{ .kind = .value_enum },
    } },
    .{ .mask = 7040, .name = "IntrinsicSAMSUNG", .parameters = &.{
        .{ .kind = .literal_integer },
    } },
};

/// The SPIR-V `BuiltIn` enumerant type.
pub const BuiltIn = enum(u32) {
    Position = 0,
    PointSize = 1,
    ClipDistance = 3,
    CullDistance = 4,
    VertexId = 5,
    InstanceId = 6,
    PrimitiveId = 7,
    InvocationId = 8,
    Layer = 9,
    ViewportIndex = 10,
    TessLevelOuter = 11,
    TessLevelInner = 12,
    TessCoord = 13,
    PatchVertices = 14,
    FragCoord = 15,
    PointCoord = 16,
    FrontFacing = 17,
    SampleId = 18,
    SamplePosition = 19,
    SampleMask = 20,
    FragDepth = 22,
    HelperInvocation = 23,
    NumWorkgroups = 24,
    WorkgroupSize = 25,
    WorkgroupId = 26,
    LocalInvocationId = 27,
    GlobalInvocationId = 28,
    LocalInvocationIndex = 29,
    WorkDim = 30,
    GlobalSize = 31,
    EnqueuedWorkgroupSize = 32,
    GlobalOffset = 33,
    GlobalLinearId = 34,
    SubgroupSize = 36,
    SubgroupMaxSize = 37,
    NumSubgroups = 38,
    NumEnqueuedSubgroups = 39,
    SubgroupId = 40,
    SubgroupLocalInvocationId = 41,
    VertexIndex = 42,
    InstanceIndex = 43,
    CoreIDARM = 4160,
    CoreCountARM = 4161,
    CoreMaxIDARM = 4162,
    WarpIDARM = 4163,
    WarpMaxIDARM = 4164,
    SubgroupEqMask = 4416,
    SubgroupGeMask = 4417,
    SubgroupGtMask = 4418,
    SubgroupLeMask = 4419,
    SubgroupLtMask = 4420,
    BaseVertex = 4424,
    BaseInstance = 4425,
    DrawIndex = 4426,
    PrimitiveShadingRateKHR = 4432,
    DeviceIndex = 4438,
    ViewIndex = 4440,
    ShadingRateKHR = 4444,
    TileOffsetQCOM = 4492,
    TileDimensionQCOM = 4493,
    TileApronSizeQCOM = 4494,
    BaryCoordNoPerspAMD = 4992,
    BaryCoordNoPerspCentroidAMD = 4993,
    BaryCoordNoPerspSampleAMD = 4994,
    BaryCoordSmoothAMD = 4995,
    BaryCoordSmoothCentroidAMD = 4996,
    BaryCoordSmoothSampleAMD = 4997,
    BaryCoordPullModelAMD = 4998,
    FragStencilRefEXT = 5014,
    RemainingRecursionLevelsAMDX = 5021,
    ShaderIndexAMDX = 5073,
    SamplerHeapEXT = 5122,
    ResourceHeapEXT = 5123,
    HitInstanceLevelAMDX = 5190,
    ViewportMaskNV = 5253,
    SecondaryPositionNV = 5257,
    SecondaryViewportMaskNV = 5258,
    PositionPerViewNV = 5261,
    ViewportMaskPerViewNV = 5262,
    FullyCoveredEXT = 5264,
    TaskCountNV = 5274,
    PrimitiveCountNV = 5275,
    PrimitiveIndicesNV = 5276,
    ClipDistancePerViewNV = 5277,
    CullDistancePerViewNV = 5278,
    LayerPerViewNV = 5279,
    MeshViewCountNV = 5280,
    MeshViewIndicesNV = 5281,
    BaryCoordKHR = 5286,
    BaryCoordNoPerspKHR = 5287,
    FragSizeEXT = 5292,
    FragInvocationCountEXT = 5293,
    PrimitivePointIndicesEXT = 5294,
    PrimitiveLineIndicesEXT = 5295,
    PrimitiveTriangleIndicesEXT = 5296,
    CullPrimitiveEXT = 5299,
    LaunchIdKHR = 5319,
    LaunchSizeKHR = 5320,
    WorldRayOriginKHR = 5321,
    WorldRayDirectionKHR = 5322,
    ObjectRayOriginKHR = 5323,
    ObjectRayDirectionKHR = 5324,
    RayTminKHR = 5325,
    RayTmaxKHR = 5326,
    InstanceCustomIndexKHR = 5327,
    ObjectToWorldKHR = 5330,
    WorldToObjectKHR = 5331,
    HitTNV = 5332,
    HitKindKHR = 5333,
    CurrentRayTimeNV = 5334,
    HitTriangleVertexPositionsKHR = 5335,
    HitMicroTriangleVertexPositionsNV = 5337,
    HitMicroTriangleVertexBarycentricsNV = 5344,
    IncomingRayFlagsKHR = 5351,
    RayGeometryIndexKHR = 5352,
    HitIsSphereNV = 5359,
    HitIsLSSNV = 5360,
    HitSpherePositionNV = 5361,
    WarpsPerSMNV = 5374,
    SMCountNV = 5375,
    WarpIDNV = 5376,
    SMIDNV = 5377,
    HitLSSPositionsNV = 5396,
    HitKindFrontFacingMicroTriangleNV = 5405,
    HitKindBackFacingMicroTriangleNV = 5406,
    HitSphereRadiusNV = 5420,
    HitLSSRadiiNV = 5421,
    ClusterIDNV = 5436,
    CullMaskKHR = 6021,
    DeviceBarrierExecutionValidINTEL = 6186,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        4160,
        4161,
        4162,
        4163,
        4164,
        4416,
        4417,
        4418,
        4419,
        4420,
        4424,
        4425,
        4426,
        4432,
        4438,
        4440,
        4444,
        4492,
        4493,
        4494,
        4992,
        4993,
        4994,
        4995,
        4996,
        4997,
        4998,
        5014,
        5021,
        5073,
        5122,
        5123,
        5190,
        5253,
        5257,
        5258,
        5261,
        5262,
        5264,
        5274,
        5275,
        5276,
        5277,
        5278,
        5279,
        5280,
        5281,
        5286,
        5287,
        5292,
        5293,
        5294,
        5295,
        5296,
        5299,
        5319,
        5320,
        5321,
        5322,
        5323,
        5324,
        5325,
        5326,
        5327,
        5330,
        5331,
        5332,
        5333,
        5334,
        5335,
        5337,
        5344,
        5351,
        5352,
        5359,
        5360,
        5361,
        5374,
        5375,
        5376,
        5377,
        5396,
        5405,
        5406,
        5420,
        5421,
        5436,
        6021,
        6186,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `Scope` enumerant type.
pub const Scope = enum(u32) {
    CrossDevice = 0,
    Device = 1,
    Workgroup = 2,
    Subgroup = 3,
    Invocation = 4,
    QueueFamily = 5,
    ShaderCallKHR = 6,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `GroupOperation` enumerant type.
pub const GroupOperation = enum(u32) {
    Reduce = 0,
    InclusiveScan = 1,
    ExclusiveScan = 2,
    ClusteredReduce = 3,
    PartitionedReduceEXT = 6,
    PartitionedInclusiveScanEXT = 7,
    PartitionedExclusiveScanEXT = 8,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        6,
        7,
        8,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `KernelEnqueueFlags` enumerant type.
pub const KernelEnqueueFlags = enum(u32) {
    NoWait = 0,
    WaitKernel = 1,
    WaitWorkGroup = 2,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `Capability` enumerant type.
pub const Capability = enum(u32) {
    Matrix = 0,
    Shader = 1,
    Geometry = 2,
    Tessellation = 3,
    Addresses = 4,
    Linkage = 5,
    Kernel = 6,
    Vector16 = 7,
    Float16Buffer = 8,
    Float16 = 9,
    Float64 = 10,
    Int64 = 11,
    Int64Atomics = 12,
    ImageBasic = 13,
    ImageReadWrite = 14,
    ImageMipmap = 15,
    Pipes = 17,
    Groups = 18,
    DeviceEnqueue = 19,
    LiteralSampler = 20,
    AtomicStorage = 21,
    Int16 = 22,
    TessellationPointSize = 23,
    GeometryPointSize = 24,
    ImageGatherExtended = 25,
    StorageImageMultisample = 27,
    UniformBufferArrayDynamicIndexing = 28,
    SampledImageArrayDynamicIndexing = 29,
    StorageBufferArrayDynamicIndexing = 30,
    StorageImageArrayDynamicIndexing = 31,
    ClipDistance = 32,
    CullDistance = 33,
    ImageCubeArray = 34,
    SampleRateShading = 35,
    ImageRect = 36,
    SampledRect = 37,
    GenericPointer = 38,
    Int8 = 39,
    InputAttachment = 40,
    SparseResidency = 41,
    MinLod = 42,
    Sampled1D = 43,
    Image1D = 44,
    SampledCubeArray = 45,
    SampledBuffer = 46,
    ImageBuffer = 47,
    ImageMSArray = 48,
    StorageImageExtendedFormats = 49,
    ImageQuery = 50,
    DerivativeControl = 51,
    InterpolationFunction = 52,
    TransformFeedback = 53,
    GeometryStreams = 54,
    StorageImageReadWithoutFormat = 55,
    StorageImageWriteWithoutFormat = 56,
    MultiViewport = 57,
    SubgroupDispatch = 58,
    NamedBarrier = 59,
    PipeStorage = 60,
    GroupNonUniform = 61,
    GroupNonUniformVote = 62,
    GroupNonUniformArithmetic = 63,
    GroupNonUniformBallot = 64,
    GroupNonUniformShuffle = 65,
    GroupNonUniformShuffleRelative = 66,
    GroupNonUniformClustered = 67,
    GroupNonUniformQuad = 68,
    ShaderLayer = 69,
    ShaderViewportIndex = 70,
    UniformDecoration = 71,
    CoreBuiltinsARM = 4165,
    TileImageColorReadAccessEXT = 4166,
    TileImageDepthReadAccessEXT = 4167,
    TileImageStencilReadAccessEXT = 4168,
    TensorsARM = 4174,
    StorageTensorArrayDynamicIndexingARM = 4175,
    StorageTensorArrayNonUniformIndexingARM = 4176,
    GraphARM = 4191,
    CooperativeMatrixLayoutsARM = 4201,
    Float8EXT = 4212,
    Float8CooperativeMatrixEXT = 4213,
    Float6EXT = 4228,
    Float4EXT = 4229,
    Float8UnsignedE8M0EXT = 4230,
    MXInt8EXT = 4231,
    BitcastExtractEXT = 4232,
    FragmentShadingRateKHR = 4422,
    SubgroupBallotKHR = 4423,
    DrawParameters = 4427,
    WorkgroupMemoryExplicitLayoutKHR = 4428,
    WorkgroupMemoryExplicitLayout8BitAccessKHR = 4429,
    WorkgroupMemoryExplicitLayout16BitAccessKHR = 4430,
    SubgroupVoteKHR = 4431,
    StorageBuffer16BitAccess = 4433,
    UniformAndStorageBuffer16BitAccess = 4434,
    StoragePushConstant16 = 4435,
    StorageInputOutput16 = 4436,
    DeviceGroup = 4437,
    MultiView = 4439,
    VariablePointersStorageBuffer = 4441,
    VariablePointers = 4442,
    AtomicStorageOps = 4445,
    SampleMaskPostDepthCoverage = 4447,
    StorageBuffer8BitAccess = 4448,
    UniformAndStorageBuffer8BitAccess = 4449,
    StoragePushConstant8 = 4450,
    DenormPreserve = 4464,
    DenormFlushToZero = 4465,
    SignedZeroInfNanPreserve = 4466,
    RoundingModeRTE = 4467,
    RoundingModeRTZ = 4468,
    RayQueryProvisionalKHR = 4471,
    RayQueryKHR = 4472,
    UntypedPointersKHR = 4473,
    RayTraversalPrimitiveCullingKHR = 4478,
    RayTracingKHR = 4479,
    TextureSampleWeightedQCOM = 4484,
    TextureBoxFilterQCOM = 4485,
    TextureBlockMatchQCOM = 4486,
    TileShadingQCOM = 4495,
    CooperativeMatrixConversionQCOM = 4496,
    TextureBlockMatch2QCOM = 4498,
    BFloat16MulAddQCOM = 4504,
    SubgroupSizeQCOM = 4506,
    VectorImageOperationsQCOM = 4509,
    MultipleWaitQueuesQCOM = 4539,
    ImageGatherLinearQCOM = 4543,
    ImageGatherExtendedModesQCOM = 4544,
    Float16ImageAMD = 5008,
    ImageGatherBiasLodAMD = 5009,
    FragmentMaskAMD = 5010,
    StencilExportEXT = 5013,
    ImageReadWriteLodAMD = 5015,
    Int64ImageEXT = 5016,
    ShaderClockKHR = 5055,
    ShaderEnqueueAMDX = 5067,
    QuadControlKHR = 5087,
    Int4TypeINTEL = 5112,
    Int4CooperativeMatrixINTEL = 5114,
    BFloat16TypeKHR = 5116,
    BFloat16DotProductKHR = 5117,
    BFloat16CooperativeMatrixKHR = 5118,
    AbortKHR = 5120,
    DescriptorHeapEXT = 5128,
    ConstantDataKHR = 5146,
    PoisonFreezeKHR = 5156,
    WeakLinkageAMD = 5181,
    RayTracingMultiLevelAccelerationStructureAMDX = 5191,
    RayQueryMultiLevelAccelerationStructureAMDX = 5192,
    SampleMaskOverrideCoverageNV = 5249,
    GeometryShaderPassthroughNV = 5251,
    ShaderViewportIndexLayerEXT = 5254,
    ShaderViewportMaskNV = 5255,
    ShaderStereoViewNV = 5259,
    PerViewAttributesNV = 5260,
    FragmentFullyCoveredEXT = 5265,
    MeshShadingNV = 5266,
    ImageFootprintNV = 5282,
    MeshShadingEXT = 5283,
    FragmentBarycentricKHR = 5284,
    ComputeDerivativeGroupQuadsKHR = 5288,
    FragmentDensityEXT = 5291,
    GroupNonUniformPartitionedEXT = 5297,
    ShaderNonUniform = 5301,
    RuntimeDescriptorArray = 5302,
    InputAttachmentArrayDynamicIndexing = 5303,
    UniformTexelBufferArrayDynamicIndexing = 5304,
    StorageTexelBufferArrayDynamicIndexing = 5305,
    UniformBufferArrayNonUniformIndexing = 5306,
    SampledImageArrayNonUniformIndexing = 5307,
    StorageBufferArrayNonUniformIndexing = 5308,
    StorageImageArrayNonUniformIndexing = 5309,
    InputAttachmentArrayNonUniformIndexing = 5310,
    UniformTexelBufferArrayNonUniformIndexing = 5311,
    StorageTexelBufferArrayNonUniformIndexing = 5312,
    RayTracingPositionFetchKHR = 5336,
    RayTracingNV = 5340,
    RayTracingMotionBlurNV = 5341,
    VulkanMemoryModel = 5345,
    VulkanMemoryModelDeviceScope = 5346,
    PhysicalStorageBufferAddresses = 5347,
    ComputeDerivativeGroupLinearKHR = 5350,
    RayTracingProvisionalKHR = 5353,
    CooperativeMatrixNV = 5357,
    FragmentShaderSampleInterlockEXT = 5363,
    FragmentShaderShadingRateInterlockEXT = 5372,
    ShaderSMBuiltinsNV = 5373,
    FragmentShaderPixelInterlockEXT = 5378,
    DemoteToHelperInvocation = 5379,
    DisplacementMicromapNV = 5380,
    RayTracingOpacityMicromapKHR = 5381,
    ShaderInvocationReorderNV = 5383,
    ShaderInvocationReorderEXT = 5388,
    BindlessTextureNV = 5390,
    RayQueryPositionFetchKHR = 5391,
    CooperativeVectorNV = 5394,
    AtomicFloat16VectorNV = 5404,
    RayTracingDisplacementMicromapNV = 5409,
    RawAccessChainsNV = 5414,
    RayTracingSpheresGeometryNV = 5418,
    RayTracingLinearSweptSpheresGeometryNV = 5419,
    PushConstantBanksNV = 5423,
    LongVectorEXT = 5425,
    Shader64BitIndexingEXT = 5426,
    CooperativeMatrixConversionsEXT = 5429,
    CooperativeMatrixReductionsEXT = 5430,
    CooperativeMatrixConversionsNV = 5431,
    CooperativeMatrixPerElementOperationsEXT = 5432,
    CooperativeMatrixTensorAddressingNV = 5433,
    CooperativeMatrixBlockLoadsNV = 5434,
    CooperativeVectorTrainingNV = 5435,
    RayTracingClusterAccelerationStructureNV = 5437,
    CooperativeMatrixGetCoordinateEXT = 5438,
    TensorAddressingNV = 5439,
    CooperativeMatrixDecodeVectorNV = 5447,
    SubgroupShuffleINTEL = 5568,
    SubgroupBufferBlockIOINTEL = 5569,
    SubgroupImageBlockIOINTEL = 5570,
    SubgroupImageMediaBlockIOINTEL = 5579,
    RoundToInfinityINTEL = 5582,
    FloatingPointModeINTEL = 5583,
    IntegerFunctions2INTEL = 5584,
    FunctionPointersINTEL = 5603,
    IndirectReferencesINTEL = 5604,
    AsmINTEL = 5606,
    AtomicFloat32MinMaxEXT = 5612,
    AtomicFloat64MinMaxEXT = 5613,
    AtomicFloat16MinMaxEXT = 5616,
    VectorComputeINTEL = 5617,
    VectorAnyINTEL = 5619,
    ExpectAssumeKHR = 5629,
    SubgroupAvcMotionEstimationINTEL = 5696,
    SubgroupAvcMotionEstimationIntraINTEL = 5697,
    SubgroupAvcMotionEstimationChromaINTEL = 5698,
    VariableLengthArrayINTEL = 5817,
    FunctionFloatControlINTEL = 5821,
    FPGAMemoryAttributesALTERA = 5824,
    FPFastMathModeINTEL = 5837,
    ArbitraryPrecisionIntegersALTERA = 5844,
    ArbitraryPrecisionFloatingPointALTERA = 5845,
    UnstructuredLoopControlsINTEL = 5886,
    FPGALoopControlsALTERA = 5888,
    KernelAttributesINTEL = 5892,
    FPGAKernelAttributesINTEL = 5897,
    FPGAMemoryAccessesALTERA = 5898,
    FPGAClusterAttributesALTERA = 5904,
    LoopFuseALTERA = 5906,
    FPGADSPControlALTERA = 5908,
    MemoryAccessAliasingINTEL = 5910,
    FPGAInvocationPipeliningAttributesALTERA = 5916,
    FPGABufferLocationALTERA = 5920,
    ArbitraryPrecisionFixedPointALTERA = 5922,
    USMStorageClassesALTERA = 5935,
    RuntimeAlignedAttributeALTERA = 5939,
    IOPipesALTERA = 5943,
    BlockingPipesALTERA = 5945,
    FPGARegALTERA = 5948,
    DotProductInputAll = 6016,
    DotProductInput4x8Bit = 6017,
    DotProductInput4x8BitPacked = 6018,
    DotProduct = 6019,
    RayCullMaskKHR = 6020,
    CooperativeMatrixKHR = 6022,
    ReplicatedCompositesEXT = 6024,
    BitInstructions = 6025,
    GroupNonUniformRotateKHR = 6026,
    FloatControls2 = 6029,
    FMAKHR = 6030,
    RayTracingOpacityMicromapExecutionModeKHR = 6032,
    AtomicFloat32AddEXT = 6033,
    AtomicFloat64AddEXT = 6034,
    LongCompositesINTEL = 6089,
    OptNoneEXT = 6094,
    AtomicFloat16AddEXT = 6095,
    DebugInfoModuleINTEL = 6114,
    BFloat16ConversionINTEL = 6115,
    SplitBarrierEXT = 6141,
    ArithmeticFenceEXT = 6144,
    FPGAClusterAttributesV2ALTERA = 6150,
    FPGAKernelAttributesv2INTEL = 6161,
    TaskSequenceALTERA = 6162,
    FPMaxErrorINTEL = 6169,
    FPGALatencyControlALTERA = 6171,
    FPGAArgumentInterfacesALTERA = 6174,
    DeviceBarrierINTEL = 6185,
    GlobalVariableHostAccessINTEL = 6187,
    GlobalVariableFPGADecorationsALTERA = 6189,
    SubgroupBitcastShuffleINTEL = 6207,
    Float8MatrixMultiplyAccumulateINTEL = 6209,
    Float4MatrixMultiplyAccumulateINTEL = 6210,
    FloatConversionsFToFINTEL = 6215,
    FloatConversionsFToSINTEL = 6216,
    SubgroupBufferPrefetchINTEL = 6220,
    BFloat16ArithmeticEXT = 6226,
    Subgroup2DBlockIOINTEL = 6228,
    Subgroup2DBlockTransformINTEL = 6229,
    Subgroup2DBlockTransposeINTEL = 6230,
    SubgroupMatrixMultiplyAccumulateINTEL = 6236,
    TernaryBitwiseFunctionINTEL = 6241,
    UntypedVariableLengthArrayINTEL = 6243,
    SpecConditionalINTEL = 6245,
    FunctionVariantsINTEL = 6246,
    AtomicBFloat16AddINTEL = 6255,
    AtomicBFloat16MinMaxINTEL = 6256,
    PredicatedIOINTEL = 6257,
    AtomicInt16CompareExchangeINTEL = 6260,
    Int16AtomicsINTEL = 6261,
    AtomicBFloat16LoadStoreINTEL = 6262,
    RoundedDivideSqrtINTEL = 6265,
    PauseINTEL = 6266,
    GroupUniformArithmeticKHR = 6400,
    TensorFloat32RoundingINTEL = 6425,
    MaskedGatherScatterINTEL = 6427,
    CacheControlsINTEL = 6441,
    RegisterLimitsINTEL = 6460,
    BindlessImagesINTEL = 6528,
    DotProductFloat16AccFloat32VALVE = 6912,
    DotProductFloat16AccFloat16VALVE = 6913,
    DotProductBFloat16AccVALVE = 6914,
    DotProductFloat8AccFloat32VALVE = 6915,
    IntrinsicSAMSUNG = 7041,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        11,
        12,
        13,
        14,
        15,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        50,
        51,
        52,
        53,
        54,
        55,
        56,
        57,
        58,
        59,
        60,
        61,
        62,
        63,
        64,
        65,
        66,
        67,
        68,
        69,
        70,
        71,
        4165,
        4166,
        4167,
        4168,
        4174,
        4175,
        4176,
        4191,
        4201,
        4212,
        4213,
        4228,
        4229,
        4230,
        4231,
        4232,
        4422,
        4423,
        4427,
        4428,
        4429,
        4430,
        4431,
        4433,
        4434,
        4435,
        4436,
        4437,
        4439,
        4441,
        4442,
        4445,
        4447,
        4448,
        4449,
        4450,
        4464,
        4465,
        4466,
        4467,
        4468,
        4471,
        4472,
        4473,
        4478,
        4479,
        4484,
        4485,
        4486,
        4495,
        4496,
        4498,
        4504,
        4506,
        4509,
        4539,
        4543,
        4544,
        5008,
        5009,
        5010,
        5013,
        5015,
        5016,
        5055,
        5067,
        5087,
        5112,
        5114,
        5116,
        5117,
        5118,
        5120,
        5128,
        5146,
        5156,
        5181,
        5191,
        5192,
        5249,
        5251,
        5254,
        5255,
        5259,
        5260,
        5265,
        5266,
        5282,
        5283,
        5284,
        5288,
        5291,
        5297,
        5301,
        5302,
        5303,
        5304,
        5305,
        5306,
        5307,
        5308,
        5309,
        5310,
        5311,
        5312,
        5336,
        5340,
        5341,
        5345,
        5346,
        5347,
        5350,
        5353,
        5357,
        5363,
        5372,
        5373,
        5378,
        5379,
        5380,
        5381,
        5383,
        5388,
        5390,
        5391,
        5394,
        5404,
        5409,
        5414,
        5418,
        5419,
        5423,
        5425,
        5426,
        5429,
        5430,
        5431,
        5432,
        5433,
        5434,
        5435,
        5437,
        5438,
        5439,
        5447,
        5568,
        5569,
        5570,
        5579,
        5582,
        5583,
        5584,
        5603,
        5604,
        5606,
        5612,
        5613,
        5616,
        5617,
        5619,
        5629,
        5696,
        5697,
        5698,
        5817,
        5821,
        5824,
        5837,
        5844,
        5845,
        5886,
        5888,
        5892,
        5897,
        5898,
        5904,
        5906,
        5908,
        5910,
        5916,
        5920,
        5922,
        5935,
        5939,
        5943,
        5945,
        5948,
        6016,
        6017,
        6018,
        6019,
        6020,
        6022,
        6024,
        6025,
        6026,
        6029,
        6030,
        6032,
        6033,
        6034,
        6089,
        6094,
        6095,
        6114,
        6115,
        6141,
        6144,
        6150,
        6161,
        6162,
        6169,
        6171,
        6174,
        6185,
        6187,
        6189,
        6207,
        6209,
        6210,
        6215,
        6216,
        6220,
        6226,
        6228,
        6229,
        6230,
        6236,
        6241,
        6243,
        6245,
        6246,
        6255,
        6256,
        6257,
        6260,
        6261,
        6262,
        6265,
        6266,
        6400,
        6425,
        6427,
        6441,
        6460,
        6528,
        6912,
        6913,
        6914,
        6915,
        7041,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `RayQueryIntersection` enumerant type.
pub const RayQueryIntersection = enum(u32) {
    RayQueryCandidateIntersectionKHR = 0,
    RayQueryCommittedIntersectionKHR = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `RayQueryCommittedIntersectionType` enumerant type.
pub const RayQueryCommittedIntersectionType = enum(u32) {
    RayQueryCommittedIntersectionNoneKHR = 0,
    RayQueryCommittedIntersectionTriangleKHR = 1,
    RayQueryCommittedIntersectionGeneratedKHR = 2,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `RayQueryCandidateIntersectionType` enumerant type.
pub const RayQueryCandidateIntersectionType = enum(u32) {
    RayQueryCandidateIntersectionTriangleKHR = 0,
    RayQueryCandidateIntersectionAABBKHR = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `PackedVectorFormat` enumerant type.
pub const PackedVectorFormat = enum(u32) {
    PackedVectorFormat4x8Bit = 0,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `CooperativeMatrixOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const CooperativeMatrixOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `CooperativeMatrixOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "NoneKHR")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixASignedComponentsKHR")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBSignedComponentsKHR")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixCSignedComponentsKHR")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixResultSignedComponentsKHR")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "SaturatingAccumulationKHR")) {
            return .{ .mask = 16 };
        }
        @compileError("Unknown CooperativeMatrixOperands enumerant: " ++ name);
    }
};

/// Flag metadata for [`CooperativeMatrixOperands`].
pub const cooperative_matrix_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "NoneKHR", .parameters = &.{} },
    .{ .mask = 1, .name = "MatrixASignedComponentsKHR", .parameters = &.{} },
    .{ .mask = 2, .name = "MatrixBSignedComponentsKHR", .parameters = &.{} },
    .{ .mask = 4, .name = "MatrixCSignedComponentsKHR", .parameters = &.{} },
    .{ .mask = 8, .name = "MatrixResultSignedComponentsKHR", .parameters = &.{} },
    .{ .mask = 16, .name = "SaturatingAccumulationKHR", .parameters = &.{} },
};

/// The SPIR-V `CooperativeMatrixLayout` enumerant type.
pub const CooperativeMatrixLayout = enum(u32) {
    RowMajorKHR = 0,
    ColumnMajorKHR = 1,
    RowBlockedInterleavedARM = 4202,
    ColumnBlockedInterleavedARM = 4203,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        4202,
        4203,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `CooperativeMatrixUse` enumerant type.
pub const CooperativeMatrixUse = enum(u32) {
    MatrixAKHR = 0,
    MatrixBKHR = 1,
    MatrixAccumulatorKHR = 2,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `CooperativeMatrixReduce` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const CooperativeMatrixReduce = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `CooperativeMatrixReduce` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "Row")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "Column")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "2x2")) {
            return .{ .mask = 4 };
        }
        @compileError("Unknown CooperativeMatrixReduce enumerant: " ++ name);
    }
};

/// Flag metadata for [`CooperativeMatrixReduce`].
pub const cooperative_matrix_reduce_flags = [_]BitFlag{
    .{ .mask = 1, .name = "Row", .parameters = &.{} },
    .{ .mask = 2, .name = "Column", .parameters = &.{} },
    .{ .mask = 4, .name = "2x2", .parameters = &.{} },
};

/// The SPIR-V `TensorClampMode` enumerant type.
pub const TensorClampMode = enum(u32) {
    Undefined = 0,
    Constant = 1,
    ClampToEdge = 2,
    Repeat = 3,
    RepeatMirrored = 4,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `TensorAddressingOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const TensorAddressingOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `TensorAddressingOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "TensorView")) {
            @compileError("TensorAddressingOperands.TensorView requires parameters; use TensorAddressingOperands.tensorView(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DecodeFunc")) {
            @compileError("TensorAddressingOperands.DecodeFunc requires parameters; use TensorAddressingOperands.decodeFunc(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "DecodeVectorFunc")) {
            @compileError("TensorAddressingOperands.DecodeVectorFunc requires parameters; use TensorAddressingOperands.decodeVectorFunc(...) instead");
        }
        @compileError("Unknown TensorAddressingOperands enumerant: " ++ name);
    }

    /// Constructs the `TensorView` flag.
    pub inline fn tensorView(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 1 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DecodeFunc` flag.
    pub inline fn decodeFunc(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 2 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `DecodeVectorFunc` flag.
    pub inline fn decodeVectorFunc(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 4 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`TensorAddressingOperands`].
pub const tensor_addressing_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "TensorView", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 2, .name = "DecodeFunc", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 4, .name = "DecodeVectorFunc", .parameters = &.{
        .{ .kind = .id },
    } },
};

/// The SPIR-V `InitializationModeQualifier` enumerant type.
pub const InitializationModeQualifier = enum(u32) {
    InitOnDeviceReprogramALTERA = 0,
    InitOnDeviceResetALTERA = 1,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `LoadCacheControl` enumerant type.
pub const LoadCacheControl = enum(u32) {
    UncachedINTEL = 0,
    CachedINTEL = 1,
    StreamingINTEL = 2,
    InvalidateAfterReadINTEL = 3,
    ConstCachedINTEL = 4,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `StoreCacheControl` enumerant type.
pub const StoreCacheControl = enum(u32) {
    UncachedINTEL = 0,
    WriteThroughINTEL = 1,
    WriteBackINTEL = 2,
    StreamingINTEL = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `NamedMaximumNumberOfRegisters` enumerant type.
pub const NamedMaximumNumberOfRegisters = enum(u32) {
    AutoINTEL = 0,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `MatrixMultiplyAccumulateOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const MatrixMultiplyAccumulateOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `MatrixMultiplyAccumulateOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "None")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixASignedComponentsINTEL")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBSignedComponentsINTEL")) {
            return .{ .mask = 2 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixCBFloat16INTEL")) {
            return .{ .mask = 4 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixResultBFloat16INTEL")) {
            return .{ .mask = 8 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedInt8INTEL")) {
            return .{ .mask = 16 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedInt8INTEL")) {
            return .{ .mask = 32 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedInt4INTEL")) {
            return .{ .mask = 64 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedInt4INTEL")) {
            return .{ .mask = 128 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixATF32INTEL")) {
            return .{ .mask = 256 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBTF32INTEL")) {
            return .{ .mask = 512 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedFloat16INTEL")) {
            return .{ .mask = 1024 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedFloat16INTEL")) {
            return .{ .mask = 2048 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedBFloat16INTEL")) {
            return .{ .mask = 4096 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedBFloat16INTEL")) {
            return .{ .mask = 8192 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedFloat8E4M3INTEL")) {
            return .{ .mask = 16384 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedFloat8E4M3INTEL")) {
            return .{ .mask = 32768 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedFloat8E5M2INTEL")) {
            return .{ .mask = 65536 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedFloat8E5M2INTEL")) {
            return .{ .mask = 131072 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixAPackedFloat4E2M1INTEL")) {
            return .{ .mask = 262144 };
        }
        if (comptime std.mem.eql(u8, name, "MatrixBPackedFloat4E2M1INTEL")) {
            return .{ .mask = 524288 };
        }
        @compileError("Unknown MatrixMultiplyAccumulateOperands enumerant: " ++ name);
    }
};

/// Flag metadata for [`MatrixMultiplyAccumulateOperands`].
pub const matrix_multiply_accumulate_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "None", .parameters = &.{} },
    .{ .mask = 1, .name = "MatrixASignedComponentsINTEL", .parameters = &.{} },
    .{ .mask = 2, .name = "MatrixBSignedComponentsINTEL", .parameters = &.{} },
    .{ .mask = 4, .name = "MatrixCBFloat16INTEL", .parameters = &.{} },
    .{ .mask = 8, .name = "MatrixResultBFloat16INTEL", .parameters = &.{} },
    .{ .mask = 16, .name = "MatrixAPackedInt8INTEL", .parameters = &.{} },
    .{ .mask = 32, .name = "MatrixBPackedInt8INTEL", .parameters = &.{} },
    .{ .mask = 64, .name = "MatrixAPackedInt4INTEL", .parameters = &.{} },
    .{ .mask = 128, .name = "MatrixBPackedInt4INTEL", .parameters = &.{} },
    .{ .mask = 256, .name = "MatrixATF32INTEL", .parameters = &.{} },
    .{ .mask = 512, .name = "MatrixBTF32INTEL", .parameters = &.{} },
    .{ .mask = 1024, .name = "MatrixAPackedFloat16INTEL", .parameters = &.{} },
    .{ .mask = 2048, .name = "MatrixBPackedFloat16INTEL", .parameters = &.{} },
    .{ .mask = 4096, .name = "MatrixAPackedBFloat16INTEL", .parameters = &.{} },
    .{ .mask = 8192, .name = "MatrixBPackedBFloat16INTEL", .parameters = &.{} },
    .{ .mask = 16384, .name = "MatrixAPackedFloat8E4M3INTEL", .parameters = &.{} },
    .{ .mask = 32768, .name = "MatrixBPackedFloat8E4M3INTEL", .parameters = &.{} },
    .{ .mask = 65536, .name = "MatrixAPackedFloat8E5M2INTEL", .parameters = &.{} },
    .{ .mask = 131072, .name = "MatrixBPackedFloat8E5M2INTEL", .parameters = &.{} },
    .{ .mask = 262144, .name = "MatrixAPackedFloat4E2M1INTEL", .parameters = &.{} },
    .{ .mask = 524288, .name = "MatrixBPackedFloat4E2M1INTEL", .parameters = &.{} },
};

/// The SPIR-V `FPEncoding` enumerant type.
pub const FPEncoding = enum(u32) {
    BFloat16KHR = 0,
    Float8E4M3EXT = 4214,
    Float8E5M2EXT = 4215,
    Float6E2M3EXT = 4223,
    Float6E3M2EXT = 4224,
    Float4E2M1EXT = 4225,
    Float8UnsignedE8M0EXT = 4226,
    MXInt8EXT = 4227,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        4214,
        4215,
        4223,
        4224,
        4225,
        4226,
        4227,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `CooperativeVectorMatrixLayout` enumerant type.
pub const CooperativeVectorMatrixLayout = enum(u32) {
    RowMajorNV = 0,
    ColumnMajorNV = 1,
    InferencingOptimalNV = 2,
    TrainingOptimalNV = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `ComponentType` enumerant type.
pub const ComponentType = enum(u32) {
    Float16NV = 0,
    Float32NV = 1,
    Float64NV = 2,
    SignedInt8NV = 3,
    SignedInt16NV = 4,
    SignedInt32NV = 5,
    SignedInt64NV = 6,
    UnsignedInt8NV = 7,
    UnsignedInt16NV = 8,
    UnsignedInt32NV = 9,
    UnsignedInt64NV = 10,
    SignedInt8PackedNV = 1000491000,
    UnsignedInt8PackedNV = 1000491001,
    FloatE4M3NV = 1000491002,
    FloatE5M2NV = 1000491003,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        1000491000,
        1000491001,
        1000491002,
        1000491003,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `GatherModes` enumerant type.
pub const GatherModes = enum(u32) {
    Gather4x1QCOM = 0,
    GatherDQCOM = 1,
    GatherH2QCOM = 2,
    GatherV2QCOM = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `AccessShape` enumerant type.
pub const AccessShape = enum(u32) {
    AccessShape2x1QCOM = 0,
    AccessShape3x1QCOM = 1,
    AccessShape4x1QCOM = 2,
    AccessShape2x2QCOM = 3,

    /// All values accepted by this enumeration.
    pub const values = [_]u32{
        0,
        1,
        2,
        3,
    };

    /// Returns the enumerant for `value`, or `null` when the value is not
    /// defined by the SPIR-V specification.
    pub fn fromInt(value: u32) ?@This() {
        for (values) |candidate| {
            if (candidate == value) return @fromBackingInt(@intCast(value));
        }
        return null;
    }

    /// Returns the specification name of `value`, or `null`.
    pub fn nameOf(value: u32) ?[]const u8 {
        const enumerant = fromInt(value) orelse return null;
        return @tagName(enumerant);
    }
};

/// The SPIR-V `TensorOperands` bit-enum operand type.
///
/// Use the generated constructor functions for flags that consume
/// parameters, for example `ImageOperands.bias(...)`.
pub const TensorOperands = struct {
    /// The raw bit mask.
    mask: u32 = 0,
    /// The number of initialized entries in `params`.
    param_count: u8 = 0,
    /// The parameters of the set flags, in increasing bit order.
    params: [max_bit_params]types.BitParam = undefined,

    /// No flags set.
    pub const none: @This() = .{};

    /// Builds a value from a raw mask and a parameter list.
    pub inline fn fromRaw(mask: u32, parameters: []const types.BitParam) @This() {
        var self: @This() = .{ .mask = mask, .param_count = @intCast(parameters.len) };
        @memcpy(self.params[0..parameters.len], parameters);
        return self;
    }

    /// Combines two values, appending the parameters of `other`.
    pub inline fn merge(self: @This(), other: @This()) @This() {
        var result = self;
        result.mask |= other.mask;
        const count: usize = @as(usize, self.param_count) + other.param_count;
        @memcpy(result.params[@as(usize, self.param_count)..count], other.params[0..other.param_count]);
        result.param_count = @intCast(count);
        return result;
    }

    /// Returns the parameters of this value.
    pub inline fn parameterSlice(self: @This()) []const types.BitParam {
        return self.params[0..self.param_count];
    }

    /// Converts an enum literal, enumeration value, integer mask, or a
    /// value of this type into this type.
    pub inline fn fromAny(value: anytype) @This() {
        const T = @TypeOf(value);
        if (T == @This()) return value;
        return switch (@typeInfo(T)) {
            .enum_literal => fromLiteral(@tagName(value)),
            .@"enum" => .{ .mask = @backingInt(value) },
            .int, .comptime_int => .{ .mask = @intCast(value) },
            else => @compileError("Expected a `TensorOperands` value, found '" ++ @typeName(T) ++ "'"),
        };
    }

    inline fn fromLiteral(comptime name: []const u8) @This() {
        if (comptime std.mem.eql(u8, name, "NoneARM")) {
            return .{ .mask = 0 };
        }
        if (comptime std.mem.eql(u8, name, "NontemporalARM")) {
            return .{ .mask = 1 };
        }
        if (comptime std.mem.eql(u8, name, "OutOfBoundsValueARM")) {
            @compileError("TensorOperands.OutOfBoundsValueARM requires parameters; use TensorOperands.outOfBoundsValueARM(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MakeElementAvailableARM")) {
            @compileError("TensorOperands.MakeElementAvailableARM requires parameters; use TensorOperands.makeElementAvailableARM(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "MakeElementVisibleARM")) {
            @compileError("TensorOperands.MakeElementVisibleARM requires parameters; use TensorOperands.makeElementVisibleARM(...) instead");
        }
        if (comptime std.mem.eql(u8, name, "NonPrivateElementARM")) {
            return .{ .mask = 16 };
        }
        @compileError("Unknown TensorOperands enumerant: " ++ name);
    }

    /// Constructs the `OutOfBoundsValueARM` flag.
    pub inline fn outOfBoundsValueARM(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 2 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakeElementAvailableARM` flag.
    pub inline fn makeElementAvailableARM(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 4 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }

    /// Constructs the `MakeElementVisibleARM` flag.
    pub inline fn makeElementVisibleARM(id_ref_value: anytype) @This() {
        var self: @This() = .{ .mask = 8 };
        self.params[self.param_count] = .{ .id = builders.id(id_ref_value) };
        self.param_count += 1;
        return self;
    }
};

/// Flag metadata for [`TensorOperands`].
pub const tensor_operands_flags = [_]BitFlag{
    .{ .mask = 0, .name = "NoneARM", .parameters = &.{} },
    .{ .mask = 1, .name = "NontemporalARM", .parameters = &.{} },
    .{ .mask = 2, .name = "OutOfBoundsValueARM", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 4, .name = "MakeElementAvailableARM", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 8, .name = "MakeElementVisibleARM", .parameters = &.{
        .{ .kind = .id },
    } },
    .{ .mask = 16, .name = "NonPrivateElementARM", .parameters = &.{} },
};

/// Returns the flag descriptions of a bit-enum operand kind.
pub fn flagsOf(comptime kind: Kind) []const BitFlag {
    return switch (kind) {
        .image_operands => &image_operands_flags,
        .fp_fast_math_mode => &fp_fast_math_mode_flags,
        .selection_control => &selection_control_flags,
        .loop_control => &loop_control_flags,
        .function_control => &function_control_flags,
        .memory_semantics => &memory_semantics_flags,
        .memory_access => &memory_access_flags,
        .kernel_profiling_info => &kernel_profiling_info_flags,
        .ray_flags => &ray_flags_flags,
        .fragment_shading_rate => &fragment_shading_rate_flags,
        .raw_access_chain_operands => &raw_access_chain_operands_flags,
        .cooperative_matrix_operands => &cooperative_matrix_operands_flags,
        .cooperative_matrix_reduce => &cooperative_matrix_reduce_flags,
        .tensor_addressing_operands => &tensor_addressing_operands_flags,
        .matrix_multiply_accumulate_operands => &matrix_multiply_accumulate_operands_flags,
        .tensor_operands => &tensor_operands_flags,
        else => &.{},
    };
}

/// Returns the flag descriptions of a parameterized value-enum operand
/// kind.
pub fn valueEnumFlagsOf(comptime kind: Kind) []const BitFlag {
    return switch (kind) {
        .execution_mode => &execution_mode_flags,
        .decoration => &decoration_flags,
        else => &.{},
    };
}
