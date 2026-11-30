//! Generated from `data/spirv.core.grammar.json`.
//! Do not edit by hand; run `zig build generate` instead.

const std = @import("std");
const enums = @import("operand_kinds.zig");
const opcodes = @import("opcodes.zig");
const builders = @import("../builders.zig");
const types = @import("../operand_types.zig");

/// A symbolic SPIR-V instruction.
///
/// Instructions without operands are represented as void union fields,
/// while instructions with operands are constructed through functions
/// named after the instruction mnemonic.
pub const Instruction = union(enum(u16)) {
    /// The `OpNop` instruction.
    OpNop,
    /// Payload of the `OpUndef` instruction.
    undef: struct {
        /// The `OpUndef` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSourceContinued` instruction.
    source_continued: struct {
        /// The `OpSourceContinued` instruction operands.
        continued_source: []const u8,
    },
    /// Payload of the `OpSource` instruction.
    source: struct {
        /// The `OpSource` instruction operands.
        source_language: enums.SourceLanguage,
        version: u32,
        file: ?types.Id = null,
        source: ?[]const u8 = null,
    },
    /// Payload of the `OpSourceExtension` instruction.
    source_extension: struct {
        /// The `OpSourceExtension` instruction operands.
        extension: []const u8,
    },
    /// Payload of the `OpName` instruction.
    name: struct {
        /// The `OpName` instruction operands.
        target: types.Id,
        name: []const u8,
    },
    /// Payload of the `OpMemberName` instruction.
    member_name: struct {
        /// The `OpMemberName` instruction operands.
        type_: types.Id,
        member: u32,
        name: []const u8,
    },
    /// Payload of the `OpString` instruction.
    string: struct {
        /// The `OpString` instruction operands.
        id_result: types.Id,
        string: []const u8,
    },
    /// Payload of the `OpLine` instruction.
    line: struct {
        /// The `OpLine` instruction operands.
        file: types.Id,
        line: u32,
        column: u32,
    },
    /// Payload of the `OpExtension` instruction.
    extension: struct {
        /// The `OpExtension` instruction operands.
        name: []const u8,
    },
    /// Payload of the `OpExtInstImport` instruction.
    ext_inst_import: struct {
        /// The `OpExtInstImport` instruction operands.
        id_result: types.Id,
        name: []const u8,
    },
    /// Payload of the `OpExtInst` instruction.
    ext_inst: struct {
        /// The `OpExtInst` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        set: types.Id,
        instruction: u32,
        operand_1_operand_2: []const types.Id = &.{},
    },
    /// Payload of the `OpMemoryModel` instruction.
    memory_model: struct {
        /// The `OpMemoryModel` instruction operands.
        addressing_model: enums.AddressingModel,
        memory_model: enums.MemoryModel,
    },
    /// Payload of the `OpEntryPoint` instruction.
    entry_point: struct {
        /// The `OpEntryPoint` instruction operands.
        execution_model: enums.ExecutionModel,
        entry_point: types.Id,
        name: []const u8,
        interface: []const types.Id = &.{},
    },
    /// Payload of the `OpExecutionMode` instruction.
    execution_mode: struct {
        /// The `OpExecutionMode` instruction operands.
        entry_point: types.Id,
        mode: enums.ExecutionMode,
    },
    /// Payload of the `OpCapability` instruction.
    capability: struct {
        /// The `OpCapability` instruction operands.
        capability: enums.Capability,
    },
    /// Payload of the `OpTypeVoid` instruction.
    type_void: struct {
        /// The `OpTypeVoid` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeBool` instruction.
    type_bool: struct {
        /// The `OpTypeBool` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeInt` instruction.
    type_int: struct {
        /// The `OpTypeInt` instruction operands.
        id_result: types.Id,
        width: u32,
        signedness: u32,
    },
    /// Payload of the `OpTypeFloat` instruction.
    type_float: struct {
        /// The `OpTypeFloat` instruction operands.
        id_result: types.Id,
        width: u32,
        floating_point_encoding: ?enums.FPEncoding = null,
    },
    /// Payload of the `OpTypeVector` instruction.
    type_vector: struct {
        /// The `OpTypeVector` instruction operands.
        id_result: types.Id,
        component_type: types.Id,
        component_count: u32,
    },
    /// Payload of the `OpTypeMatrix` instruction.
    type_matrix: struct {
        /// The `OpTypeMatrix` instruction operands.
        id_result: types.Id,
        column_type: types.Id,
        column_count: u32,
    },
    /// Payload of the `OpTypeImage` instruction.
    type_image: struct {
        /// The `OpTypeImage` instruction operands.
        id_result: types.Id,
        sampled_type: types.Id,
        dim: enums.Dim,
        depth: u32,
        arrayed: u32,
        ms: u32,
        sampled: u32,
        image_format: enums.ImageFormat,
        access_qualifier: ?enums.AccessQualifier = null,
    },
    /// Payload of the `OpTypeSampler` instruction.
    type_sampler: struct {
        /// The `OpTypeSampler` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeSampledImage` instruction.
    type_sampled_image: struct {
        /// The `OpTypeSampledImage` instruction operands.
        id_result: types.Id,
        image_type: types.Id,
    },
    /// Payload of the `OpTypeArray` instruction.
    type_array: struct {
        /// The `OpTypeArray` instruction operands.
        id_result: types.Id,
        element_type: types.Id,
        length: types.Id,
    },
    /// Payload of the `OpTypeRuntimeArray` instruction.
    type_runtime_array: struct {
        /// The `OpTypeRuntimeArray` instruction operands.
        id_result: types.Id,
        element_type: types.Id,
    },
    /// Payload of the `OpTypeStruct` instruction.
    type_struct: struct {
        /// The `OpTypeStruct` instruction operands.
        id_result: types.Id,
        member_0_type_member_1_type: []const types.Id = &.{},
    },
    /// Payload of the `OpTypeOpaque` instruction.
    type_opaque: struct {
        /// The `OpTypeOpaque` instruction operands.
        id_result: types.Id,
        the_name_of_the_opaque_type: []const u8,
    },
    /// Payload of the `OpTypePointer` instruction.
    type_pointer: struct {
        /// The `OpTypePointer` instruction operands.
        id_result: types.Id,
        storage_class: enums.StorageClass,
        type_: types.Id,
    },
    /// Payload of the `OpTypeFunction` instruction.
    type_function: struct {
        /// The `OpTypeFunction` instruction operands.
        id_result: types.Id,
        return_type: types.Id,
        parameter_0_type_parameter_1_type: []const types.Id = &.{},
    },
    /// Payload of the `OpTypeEvent` instruction.
    type_event: struct {
        /// The `OpTypeEvent` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeDeviceEvent` instruction.
    type_device_event: struct {
        /// The `OpTypeDeviceEvent` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeReserveId` instruction.
    type_reserve_id: struct {
        /// The `OpTypeReserveId` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeQueue` instruction.
    type_queue: struct {
        /// The `OpTypeQueue` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypePipe` instruction.
    type_pipe: struct {
        /// The `OpTypePipe` instruction operands.
        id_result: types.Id,
        qualifier: enums.AccessQualifier,
    },
    /// Payload of the `OpTypeForwardPointer` instruction.
    type_forward_pointer: struct {
        /// The `OpTypeForwardPointer` instruction operands.
        pointer_type: types.Id,
        storage_class: enums.StorageClass,
    },
    /// Payload of the `OpConstantTrue` instruction.
    constant_true: struct {
        /// The `OpConstantTrue` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpConstantFalse` instruction.
    constant_false: struct {
        /// The `OpConstantFalse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpConstant` instruction.
    constant: struct {
        /// The `OpConstant` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Number,
    },
    /// Payload of the `OpConstantComposite` instruction.
    constant_composite: struct {
        /// The `OpConstantComposite` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpConstantSampler` instruction.
    constant_sampler: struct {
        /// The `OpConstantSampler` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampler_addressing_mode: enums.SamplerAddressingMode,
        param: u32,
        sampler_filter_mode: enums.SamplerFilterMode,
    },
    /// Payload of the `OpConstantNull` instruction.
    constant_null: struct {
        /// The `OpConstantNull` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSpecConstantTrue` instruction.
    spec_constant_true: struct {
        /// The `OpSpecConstantTrue` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSpecConstantFalse` instruction.
    spec_constant_false: struct {
        /// The `OpSpecConstantFalse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSpecConstant` instruction.
    spec_constant: struct {
        /// The `OpSpecConstant` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Number,
    },
    /// Payload of the `OpSpecConstantComposite` instruction.
    spec_constant_composite: struct {
        /// The `OpSpecConstantComposite` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpSpecConstantOp` instruction.
    spec_constant_op: struct {
        /// The `OpSpecConstantOp` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        opcode: opcodes.Opcode,
    },
    /// Payload of the `OpFunction` instruction.
    function: struct {
        /// The `OpFunction` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        function_control: enums.FunctionControl,
        function_type: types.Id,
    },
    /// Payload of the `OpFunctionParameter` instruction.
    function_parameter: struct {
        /// The `OpFunctionParameter` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// The `OpFunctionEnd` instruction.
    OpFunctionEnd,
    /// Payload of the `OpFunctionCall` instruction.
    function_call: struct {
        /// The `OpFunctionCall` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        function: types.Id,
        argument_0_argument_1: []const types.Id = &.{},
    },
    /// Payload of the `OpVariable` instruction.
    variable: struct {
        /// The `OpVariable` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        storage_class: enums.StorageClass,
        initializer: ?types.Id = null,
    },
    /// Payload of the `OpImageTexelPointer` instruction.
    image_texel_pointer: struct {
        /// The `OpImageTexelPointer` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        sample: types.Id,
    },
    /// Payload of the `OpLoad` instruction.
    load: struct {
        /// The `OpLoad` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpStore` instruction.
    store: struct {
        /// The `OpStore` instruction operands.
        pointer: types.Id,
        object: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCopyMemory` instruction.
    copy_memory: struct {
        /// The `OpCopyMemory` instruction operands.
        target: types.Id,
        source: types.Id,
        memory_access: ?enums.MemoryAccess = null,
        memory_access_2: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCopyMemorySized` instruction.
    copy_memory_sized: struct {
        /// The `OpCopyMemorySized` instruction operands.
        target: types.Id,
        source: types.Id,
        size: types.Id,
        memory_access: ?enums.MemoryAccess = null,
        memory_access_2: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpAccessChain` instruction.
    access_chain: struct {
        /// The `OpAccessChain` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpInBoundsAccessChain` instruction.
    in_bounds_access_chain: struct {
        /// The `OpInBoundsAccessChain` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpPtrAccessChain` instruction.
    ptr_access_chain: struct {
        /// The `OpPtrAccessChain` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        element: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpArrayLength` instruction.
    array_length: struct {
        /// The `OpArrayLength` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        structure: types.Id,
        array_member: u32,
    },
    /// Payload of the `OpGenericPtrMemSemantics` instruction.
    generic_ptr_mem_semantics: struct {
        /// The `OpGenericPtrMemSemantics` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpInBoundsPtrAccessChain` instruction.
    in_bounds_ptr_access_chain: struct {
        /// The `OpInBoundsPtrAccessChain` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        element: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpDecorate` instruction.
    decorate: struct {
        /// The `OpDecorate` instruction operands.
        target: types.Id,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpMemberDecorate` instruction.
    member_decorate: struct {
        /// The `OpMemberDecorate` instruction operands.
        structure_type: types.Id,
        member: u32,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpDecorationGroup` instruction.
    decoration_group: struct {
        /// The `OpDecorationGroup` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpGroupDecorate` instruction.
    group_decorate: struct {
        /// The `OpGroupDecorate` instruction operands.
        decoration_group: types.Id,
        targets: []const types.Id = &.{},
    },
    /// Payload of the `OpGroupMemberDecorate` instruction.
    group_member_decorate: struct {
        /// The `OpGroupMemberDecorate` instruction operands.
        decoration_group: types.Id,
        targets: []const types.PairIdRefLiteralInteger = &.{},
    },
    /// Payload of the `OpVectorExtractDynamic` instruction.
    vector_extract_dynamic: struct {
        /// The `OpVectorExtractDynamic` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpVectorInsertDynamic` instruction.
    vector_insert_dynamic: struct {
        /// The `OpVectorInsertDynamic` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
        component: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpVectorShuffle` instruction.
    vector_shuffle: struct {
        /// The `OpVectorShuffle` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        components: []const u32 = &.{},
    },
    /// Payload of the `OpCompositeConstruct` instruction.
    composite_construct: struct {
        /// The `OpCompositeConstruct` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpCompositeExtract` instruction.
    composite_extract: struct {
        /// The `OpCompositeExtract` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        composite: types.Id,
        indexes: []const u32 = &.{},
    },
    /// Payload of the `OpCompositeInsert` instruction.
    composite_insert: struct {
        /// The `OpCompositeInsert` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        object: types.Id,
        composite: types.Id,
        indexes: []const u32 = &.{},
    },
    /// Payload of the `OpCopyObject` instruction.
    copy_object: struct {
        /// The `OpCopyObject` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpTranspose` instruction.
    transpose: struct {
        /// The `OpTranspose` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
    },
    /// Payload of the `OpSampledImage` instruction.
    sampled_image: struct {
        /// The `OpSampledImage` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        sampler: types.Id,
    },
    /// Payload of the `OpImageSampleImplicitLod` instruction.
    image_sample_implicit_lod: struct {
        /// The `OpImageSampleImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSampleExplicitLod` instruction.
    image_sample_explicit_lod: struct {
        /// The `OpImageSampleExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSampleDrefImplicitLod` instruction.
    image_sample_dref_implicit_lod: struct {
        /// The `OpImageSampleDrefImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSampleDrefExplicitLod` instruction.
    image_sample_dref_explicit_lod: struct {
        /// The `OpImageSampleDrefExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSampleProjImplicitLod` instruction.
    image_sample_proj_implicit_lod: struct {
        /// The `OpImageSampleProjImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSampleProjExplicitLod` instruction.
    image_sample_proj_explicit_lod: struct {
        /// The `OpImageSampleProjExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSampleProjDrefImplicitLod` instruction.
    image_sample_proj_dref_implicit_lod: struct {
        /// The `OpImageSampleProjDrefImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSampleProjDrefExplicitLod` instruction.
    image_sample_proj_dref_explicit_lod: struct {
        /// The `OpImageSampleProjDrefExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageFetch` instruction.
    image_fetch: struct {
        /// The `OpImageFetch` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageGather` instruction.
    image_gather: struct {
        /// The `OpImageGather` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        component: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageDrefGather` instruction.
    image_dref_gather: struct {
        /// The `OpImageDrefGather` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageRead` instruction.
    image_read: struct {
        /// The `OpImageRead` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageWrite` instruction.
    image_write: struct {
        /// The `OpImageWrite` instruction operands.
        image: types.Id,
        coordinate: types.Id,
        texel: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImage` instruction.
    image: struct {
        /// The `OpImage` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
    },
    /// Payload of the `OpImageQueryFormat` instruction.
    image_query_format: struct {
        /// The `OpImageQueryFormat` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
    },
    /// Payload of the `OpImageQueryOrder` instruction.
    image_query_order: struct {
        /// The `OpImageQueryOrder` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
    },
    /// Payload of the `OpImageQuerySizeLod` instruction.
    image_query_size_lod: struct {
        /// The `OpImageQuerySizeLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        level_of_detail: types.Id,
    },
    /// Payload of the `OpImageQuerySize` instruction.
    image_query_size: struct {
        /// The `OpImageQuerySize` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
    },
    /// Payload of the `OpImageQueryLod` instruction.
    image_query_lod: struct {
        /// The `OpImageQueryLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
    },
    /// Payload of the `OpImageQueryLevels` instruction.
    image_query_levels: struct {
        /// The `OpImageQueryLevels` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
    },
    /// Payload of the `OpImageQuerySamples` instruction.
    image_query_samples: struct {
        /// The `OpImageQuerySamples` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
    },
    /// Payload of the `OpConvertFToU` instruction.
    convert_f_to_u: struct {
        /// The `OpConvertFToU` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        float_value: types.Id,
    },
    /// Payload of the `OpConvertFToS` instruction.
    convert_f_to_s: struct {
        /// The `OpConvertFToS` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        float_value: types.Id,
    },
    /// Payload of the `OpConvertSToF` instruction.
    convert_s_to_f: struct {
        /// The `OpConvertSToF` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        signed_value: types.Id,
    },
    /// Payload of the `OpConvertUToF` instruction.
    convert_u_to_f: struct {
        /// The `OpConvertUToF` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        unsigned_value: types.Id,
    },
    /// Payload of the `OpUConvert` instruction.
    u_convert: struct {
        /// The `OpUConvert` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        unsigned_value: types.Id,
    },
    /// Payload of the `OpSConvert` instruction.
    s_convert: struct {
        /// The `OpSConvert` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        signed_value: types.Id,
    },
    /// Payload of the `OpFConvert` instruction.
    f_convert: struct {
        /// The `OpFConvert` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        float_value: types.Id,
    },
    /// Payload of the `OpQuantizeToF16` instruction.
    quantize_to_f16: struct {
        /// The `OpQuantizeToF16` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpConvertPtrToU` instruction.
    convert_ptr_to_u: struct {
        /// The `OpConvertPtrToU` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpSatConvertSToU` instruction.
    sat_convert_s_to_u: struct {
        /// The `OpSatConvertSToU` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        signed_value: types.Id,
    },
    /// Payload of the `OpSatConvertUToS` instruction.
    sat_convert_u_to_s: struct {
        /// The `OpSatConvertUToS` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        unsigned_value: types.Id,
    },
    /// Payload of the `OpConvertUToPtr` instruction.
    convert_u_to_ptr: struct {
        /// The `OpConvertUToPtr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        integer_value: types.Id,
    },
    /// Payload of the `OpPtrCastToGeneric` instruction.
    ptr_cast_to_generic: struct {
        /// The `OpPtrCastToGeneric` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpGenericCastToPtr` instruction.
    generic_cast_to_ptr: struct {
        /// The `OpGenericCastToPtr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpGenericCastToPtrExplicit` instruction.
    generic_cast_to_ptr_explicit: struct {
        /// The `OpGenericCastToPtrExplicit` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        storage: enums.StorageClass,
    },
    /// Payload of the `OpBitcast` instruction.
    bitcast: struct {
        /// The `OpBitcast` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpSNegate` instruction.
    s_negate: struct {
        /// The `OpSNegate` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpFNegate` instruction.
    f_negate: struct {
        /// The `OpFNegate` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpIAdd` instruction.
    i_add: struct {
        /// The `OpIAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFAdd` instruction.
    f_add: struct {
        /// The `OpFAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpISub` instruction.
    i_sub: struct {
        /// The `OpISub` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFSub` instruction.
    f_sub: struct {
        /// The `OpFSub` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpIMul` instruction.
    i_mul: struct {
        /// The `OpIMul` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFMul` instruction.
    f_mul: struct {
        /// The `OpFMul` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUDiv` instruction.
    u_div: struct {
        /// The `OpUDiv` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSDiv` instruction.
    s_div: struct {
        /// The `OpSDiv` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFDiv` instruction.
    f_div: struct {
        /// The `OpFDiv` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUMod` instruction.
    u_mod: struct {
        /// The `OpUMod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSRem` instruction.
    s_rem: struct {
        /// The `OpSRem` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSMod` instruction.
    s_mod: struct {
        /// The `OpSMod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFRem` instruction.
    f_rem: struct {
        /// The `OpFRem` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFMod` instruction.
    f_mod: struct {
        /// The `OpFMod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpVectorTimesScalar` instruction.
    vector_times_scalar: struct {
        /// The `OpVectorTimesScalar` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
        scalar: types.Id,
    },
    /// Payload of the `OpMatrixTimesScalar` instruction.
    matrix_times_scalar: struct {
        /// The `OpMatrixTimesScalar` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
        scalar: types.Id,
    },
    /// Payload of the `OpVectorTimesMatrix` instruction.
    vector_times_matrix: struct {
        /// The `OpVectorTimesMatrix` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
        matrix: types.Id,
    },
    /// Payload of the `OpMatrixTimesVector` instruction.
    matrix_times_vector: struct {
        /// The `OpMatrixTimesVector` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
        vector: types.Id,
    },
    /// Payload of the `OpMatrixTimesMatrix` instruction.
    matrix_times_matrix: struct {
        /// The `OpMatrixTimesMatrix` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        left_matrix: types.Id,
        right_matrix: types.Id,
    },
    /// Payload of the `OpOuterProduct` instruction.
    outer_product: struct {
        /// The `OpOuterProduct` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
    },
    /// Payload of the `OpDot` instruction.
    dot: struct {
        /// The `OpDot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
    },
    /// Payload of the `OpIAddCarry` instruction.
    i_add_carry: struct {
        /// The `OpIAddCarry` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpISubBorrow` instruction.
    i_sub_borrow: struct {
        /// The `OpISubBorrow` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUMulExtended` instruction.
    u_mul_extended: struct {
        /// The `OpUMulExtended` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSMulExtended` instruction.
    s_mul_extended: struct {
        /// The `OpSMulExtended` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpAny` instruction.
    any: struct {
        /// The `OpAny` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
    },
    /// Payload of the `OpAll` instruction.
    all: struct {
        /// The `OpAll` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector: types.Id,
    },
    /// Payload of the `OpIsNan` instruction.
    is_nan: struct {
        /// The `OpIsNan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
    },
    /// Payload of the `OpIsInf` instruction.
    is_inf: struct {
        /// The `OpIsInf` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
    },
    /// Payload of the `OpIsFinite` instruction.
    is_finite: struct {
        /// The `OpIsFinite` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
    },
    /// Payload of the `OpIsNormal` instruction.
    is_normal: struct {
        /// The `OpIsNormal` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
    },
    /// Payload of the `OpSignBitSet` instruction.
    sign_bit_set: struct {
        /// The `OpSignBitSet` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
    },
    /// Payload of the `OpLessOrGreater` instruction.
    less_or_greater: struct {
        /// The `OpLessOrGreater` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
        y: types.Id,
    },
    /// Payload of the `OpOrdered` instruction.
    ordered: struct {
        /// The `OpOrdered` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
        y: types.Id,
    },
    /// Payload of the `OpUnordered` instruction.
    unordered: struct {
        /// The `OpUnordered` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        x: types.Id,
        y: types.Id,
    },
    /// Payload of the `OpLogicalEqual` instruction.
    logical_equal: struct {
        /// The `OpLogicalEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpLogicalNotEqual` instruction.
    logical_not_equal: struct {
        /// The `OpLogicalNotEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpLogicalOr` instruction.
    logical_or: struct {
        /// The `OpLogicalOr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpLogicalAnd` instruction.
    logical_and: struct {
        /// The `OpLogicalAnd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpLogicalNot` instruction.
    logical_not: struct {
        /// The `OpLogicalNot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpSelect` instruction.
    select: struct {
        /// The `OpSelect` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        condition: types.Id,
        object_1: types.Id,
        object_2: types.Id,
    },
    /// Payload of the `OpIEqual` instruction.
    i_equal: struct {
        /// The `OpIEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpINotEqual` instruction.
    i_not_equal: struct {
        /// The `OpINotEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUGreaterThan` instruction.
    u_greater_than: struct {
        /// The `OpUGreaterThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSGreaterThan` instruction.
    s_greater_than: struct {
        /// The `OpSGreaterThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUGreaterThanEqual` instruction.
    u_greater_than_equal: struct {
        /// The `OpUGreaterThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSGreaterThanEqual` instruction.
    s_greater_than_equal: struct {
        /// The `OpSGreaterThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpULessThan` instruction.
    u_less_than: struct {
        /// The `OpULessThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSLessThan` instruction.
    s_less_than: struct {
        /// The `OpSLessThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpULessThanEqual` instruction.
    u_less_than_equal: struct {
        /// The `OpULessThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpSLessThanEqual` instruction.
    s_less_than_equal: struct {
        /// The `OpSLessThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdEqual` instruction.
    f_ord_equal: struct {
        /// The `OpFOrdEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordEqual` instruction.
    f_unord_equal: struct {
        /// The `OpFUnordEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdNotEqual` instruction.
    f_ord_not_equal: struct {
        /// The `OpFOrdNotEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordNotEqual` instruction.
    f_unord_not_equal: struct {
        /// The `OpFUnordNotEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdLessThan` instruction.
    f_ord_less_than: struct {
        /// The `OpFOrdLessThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordLessThan` instruction.
    f_unord_less_than: struct {
        /// The `OpFUnordLessThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdGreaterThan` instruction.
    f_ord_greater_than: struct {
        /// The `OpFOrdGreaterThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordGreaterThan` instruction.
    f_unord_greater_than: struct {
        /// The `OpFUnordGreaterThan` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdLessThanEqual` instruction.
    f_ord_less_than_equal: struct {
        /// The `OpFOrdLessThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordLessThanEqual` instruction.
    f_unord_less_than_equal: struct {
        /// The `OpFUnordLessThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFOrdGreaterThanEqual` instruction.
    f_ord_greater_than_equal: struct {
        /// The `OpFOrdGreaterThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpFUnordGreaterThanEqual` instruction.
    f_unord_greater_than_equal: struct {
        /// The `OpFUnordGreaterThanEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpShiftRightLogical` instruction.
    shift_right_logical: struct {
        /// The `OpShiftRightLogical` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        shift: types.Id,
    },
    /// Payload of the `OpShiftRightArithmetic` instruction.
    shift_right_arithmetic: struct {
        /// The `OpShiftRightArithmetic` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        shift: types.Id,
    },
    /// Payload of the `OpShiftLeftLogical` instruction.
    shift_left_logical: struct {
        /// The `OpShiftLeftLogical` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        shift: types.Id,
    },
    /// Payload of the `OpBitwiseOr` instruction.
    bitwise_or: struct {
        /// The `OpBitwiseOr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpBitwiseXor` instruction.
    bitwise_xor: struct {
        /// The `OpBitwiseXor` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpBitwiseAnd` instruction.
    bitwise_and: struct {
        /// The `OpBitwiseAnd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpNot` instruction.
    not: struct {
        /// The `OpNot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpBitFieldInsert` instruction.
    bit_field_insert: struct {
        /// The `OpBitFieldInsert` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        insert: types.Id,
        offset: types.Id,
        count: types.Id,
    },
    /// Payload of the `OpBitFieldSExtract` instruction.
    bit_field_s_extract: struct {
        /// The `OpBitFieldSExtract` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        offset: types.Id,
        count: types.Id,
    },
    /// Payload of the `OpBitFieldUExtract` instruction.
    bit_field_u_extract: struct {
        /// The `OpBitFieldUExtract` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        offset: types.Id,
        count: types.Id,
    },
    /// Payload of the `OpBitReverse` instruction.
    bit_reverse: struct {
        /// The `OpBitReverse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
    },
    /// Payload of the `OpBitCount` instruction.
    bit_count: struct {
        /// The `OpBitCount` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
    },
    /// Payload of the `OpDPdx` instruction.
    d_pdx: struct {
        /// The `OpDPdx` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpDPdy` instruction.
    d_pdy: struct {
        /// The `OpDPdy` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpFwidth` instruction.
    fwidth: struct {
        /// The `OpFwidth` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpDPdxFine` instruction.
    d_pdx_fine: struct {
        /// The `OpDPdxFine` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpDPdyFine` instruction.
    d_pdy_fine: struct {
        /// The `OpDPdyFine` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpFwidthFine` instruction.
    fwidth_fine: struct {
        /// The `OpFwidthFine` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpDPdxCoarse` instruction.
    d_pdx_coarse: struct {
        /// The `OpDPdxCoarse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpDPdyCoarse` instruction.
    d_pdy_coarse: struct {
        /// The `OpDPdyCoarse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// Payload of the `OpFwidthCoarse` instruction.
    fwidth_coarse: struct {
        /// The `OpFwidthCoarse` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        p: types.Id,
    },
    /// The `OpEmitVertex` instruction.
    OpEmitVertex,
    /// The `OpEndPrimitive` instruction.
    OpEndPrimitive,
    /// Payload of the `OpEmitStreamVertex` instruction.
    emit_stream_vertex: struct {
        /// The `OpEmitStreamVertex` instruction operands.
        stream: types.Id,
    },
    /// Payload of the `OpEndStreamPrimitive` instruction.
    end_stream_primitive: struct {
        /// The `OpEndStreamPrimitive` instruction operands.
        stream: types.Id,
    },
    /// Payload of the `OpControlBarrier` instruction.
    control_barrier: struct {
        /// The `OpControlBarrier` instruction operands.
        execution: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpMemoryBarrier` instruction.
    memory_barrier: struct {
        /// The `OpMemoryBarrier` instruction operands.
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpAtomicLoad` instruction.
    atomic_load: struct {
        /// The `OpAtomicLoad` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpAtomicStore` instruction.
    atomic_store: struct {
        /// The `OpAtomicStore` instruction operands.
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicExchange` instruction.
    atomic_exchange: struct {
        /// The `OpAtomicExchange` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicCompareExchange` instruction.
    atomic_compare_exchange: struct {
        /// The `OpAtomicCompareExchange` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        equal: types.Id,
        unequal: types.Id,
        value: types.Id,
        comparator: types.Id,
    },
    /// Payload of the `OpAtomicCompareExchangeWeak` instruction.
    atomic_compare_exchange_weak: struct {
        /// The `OpAtomicCompareExchangeWeak` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        equal: types.Id,
        unequal: types.Id,
        value: types.Id,
        comparator: types.Id,
    },
    /// Payload of the `OpAtomicIIncrement` instruction.
    atomic_i_increment: struct {
        /// The `OpAtomicIIncrement` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpAtomicIDecrement` instruction.
    atomic_i_decrement: struct {
        /// The `OpAtomicIDecrement` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpAtomicIAdd` instruction.
    atomic_i_add: struct {
        /// The `OpAtomicIAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicISub` instruction.
    atomic_i_sub: struct {
        /// The `OpAtomicISub` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicSMin` instruction.
    atomic_s_min: struct {
        /// The `OpAtomicSMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicUMin` instruction.
    atomic_u_min: struct {
        /// The `OpAtomicUMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicSMax` instruction.
    atomic_s_max: struct {
        /// The `OpAtomicSMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicUMax` instruction.
    atomic_u_max: struct {
        /// The `OpAtomicUMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicAnd` instruction.
    atomic_and: struct {
        /// The `OpAtomicAnd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicOr` instruction.
    atomic_or: struct {
        /// The `OpAtomicOr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicXor` instruction.
    atomic_xor: struct {
        /// The `OpAtomicXor` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpPhi` instruction.
    phi: struct {
        /// The `OpPhi` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        variable_parent: []const types.PairIdRefIdRef = &.{},
    },
    /// Payload of the `OpLoopMerge` instruction.
    loop_merge: struct {
        /// The `OpLoopMerge` instruction operands.
        merge_block: types.Id,
        continue_target: types.Id,
        loop_control: enums.LoopControl,
    },
    /// Payload of the `OpSelectionMerge` instruction.
    selection_merge: struct {
        /// The `OpSelectionMerge` instruction operands.
        merge_block: types.Id,
        selection_control: enums.SelectionControl,
    },
    /// Payload of the `OpLabel` instruction.
    label: struct {
        /// The `OpLabel` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpBranch` instruction.
    branch: struct {
        /// The `OpBranch` instruction operands.
        target_label: types.Id,
    },
    /// Payload of the `OpBranchConditional` instruction.
    branch_conditional: struct {
        /// The `OpBranchConditional` instruction operands.
        condition: types.Id,
        true_label: types.Id,
        false_label: types.Id,
        branch_weights: []const u32 = &.{},
    },
    /// Payload of the `OpSwitch` instruction.
    switch_: struct {
        /// The `OpSwitch` instruction operands.
        selector: types.Id,
        default: types.Id,
        target: []const types.PairLiteralIntegerIdRef = &.{},
    },
    /// The `OpKill` instruction.
    OpKill,
    /// The `OpReturn` instruction.
    OpReturn,
    /// Payload of the `OpReturnValue` instruction.
    return_value: struct {
        /// The `OpReturnValue` instruction operands.
        value: types.Id,
    },
    /// The `OpUnreachable` instruction.
    OpUnreachable,
    /// Payload of the `OpLifetimeStart` instruction.
    lifetime_start: struct {
        /// The `OpLifetimeStart` instruction operands.
        pointer: types.Id,
        size: u32,
    },
    /// Payload of the `OpLifetimeStop` instruction.
    lifetime_stop: struct {
        /// The `OpLifetimeStop` instruction operands.
        pointer: types.Id,
        size: u32,
    },
    /// Payload of the `OpGroupAsyncCopy` instruction.
    group_async_copy: struct {
        /// The `OpGroupAsyncCopy` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        destination: types.Id,
        source: types.Id,
        num_elements: types.Id,
        stride: types.Id,
        event: types.Id,
    },
    /// Payload of the `OpGroupWaitEvents` instruction.
    group_wait_events: struct {
        /// The `OpGroupWaitEvents` instruction operands.
        execution: types.Id,
        num_events: types.Id,
        events_list: types.Id,
    },
    /// Payload of the `OpGroupAll` instruction.
    group_all: struct {
        /// The `OpGroupAll` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupAny` instruction.
    group_any: struct {
        /// The `OpGroupAny` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupBroadcast` instruction.
    group_broadcast: struct {
        /// The `OpGroupBroadcast` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        local_id: types.Id,
    },
    /// Payload of the `OpGroupIAdd` instruction.
    group_i_add: struct {
        /// The `OpGroupIAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFAdd` instruction.
    group_f_add: struct {
        /// The `OpGroupFAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFMin` instruction.
    group_f_min: struct {
        /// The `OpGroupFMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupUMin` instruction.
    group_u_min: struct {
        /// The `OpGroupUMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupSMin` instruction.
    group_s_min: struct {
        /// The `OpGroupSMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFMax` instruction.
    group_f_max: struct {
        /// The `OpGroupFMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupUMax` instruction.
    group_u_max: struct {
        /// The `OpGroupUMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupSMax` instruction.
    group_s_max: struct {
        /// The `OpGroupSMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpReadPipe` instruction.
    read_pipe: struct {
        /// The `OpReadPipe` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpWritePipe` instruction.
    write_pipe: struct {
        /// The `OpWritePipe` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpReservedReadPipe` instruction.
    reserved_read_pipe: struct {
        /// The `OpReservedReadPipe` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        reserve_id: types.Id,
        index: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpReservedWritePipe` instruction.
    reserved_write_pipe: struct {
        /// The `OpReservedWritePipe` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        reserve_id: types.Id,
        index: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpReserveReadPipePackets` instruction.
    reserve_read_pipe_packets: struct {
        /// The `OpReserveReadPipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        num_packets: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpReserveWritePipePackets` instruction.
    reserve_write_pipe_packets: struct {
        /// The `OpReserveWritePipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        num_packets: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpCommitReadPipe` instruction.
    commit_read_pipe: struct {
        /// The `OpCommitReadPipe` instruction operands.
        pipe: types.Id,
        reserve_id: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpCommitWritePipe` instruction.
    commit_write_pipe: struct {
        /// The `OpCommitWritePipe` instruction operands.
        pipe: types.Id,
        reserve_id: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpIsValidReserveId` instruction.
    is_valid_reserve_id: struct {
        /// The `OpIsValidReserveId` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        reserve_id: types.Id,
    },
    /// Payload of the `OpGetNumPipePackets` instruction.
    get_num_pipe_packets: struct {
        /// The `OpGetNumPipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpGetMaxPipePackets` instruction.
    get_max_pipe_packets: struct {
        /// The `OpGetMaxPipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpGroupReserveReadPipePackets` instruction.
    group_reserve_read_pipe_packets: struct {
        /// The `OpGroupReserveReadPipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        pipe: types.Id,
        num_packets: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpGroupReserveWritePipePackets` instruction.
    group_reserve_write_pipe_packets: struct {
        /// The `OpGroupReserveWritePipePackets` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        pipe: types.Id,
        num_packets: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpGroupCommitReadPipe` instruction.
    group_commit_read_pipe: struct {
        /// The `OpGroupCommitReadPipe` instruction operands.
        execution: types.Id,
        pipe: types.Id,
        reserve_id: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpGroupCommitWritePipe` instruction.
    group_commit_write_pipe: struct {
        /// The `OpGroupCommitWritePipe` instruction operands.
        execution: types.Id,
        pipe: types.Id,
        reserve_id: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpEnqueueMarker` instruction.
    enqueue_marker: struct {
        /// The `OpEnqueueMarker` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        queue: types.Id,
        num_events: types.Id,
        wait_events: types.Id,
        ret_event: types.Id,
    },
    /// Payload of the `OpEnqueueKernel` instruction.
    enqueue_kernel: struct {
        /// The `OpEnqueueKernel` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        queue: types.Id,
        flags: types.Id,
        nd_range: types.Id,
        num_events: types.Id,
        wait_events: types.Id,
        ret_event: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
        local_size: []const types.Id = &.{},
    },
    /// Payload of the `OpGetKernelNDrangeSubGroupCount` instruction.
    get_kernel_n_drange_sub_group_count: struct {
        /// The `OpGetKernelNDrangeSubGroupCount` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        nd_range: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpGetKernelNDrangeMaxSubGroupSize` instruction.
    get_kernel_n_drange_max_sub_group_size: struct {
        /// The `OpGetKernelNDrangeMaxSubGroupSize` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        nd_range: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpGetKernelWorkGroupSize` instruction.
    get_kernel_work_group_size: struct {
        /// The `OpGetKernelWorkGroupSize` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpGetKernelPreferredWorkGroupSizeMultiple` instruction.
    get_kernel_preferred_work_group_size_multiple: struct {
        /// The `OpGetKernelPreferredWorkGroupSizeMultiple` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpRetainEvent` instruction.
    retain_event: struct {
        /// The `OpRetainEvent` instruction operands.
        event: types.Id,
    },
    /// Payload of the `OpReleaseEvent` instruction.
    release_event: struct {
        /// The `OpReleaseEvent` instruction operands.
        event: types.Id,
    },
    /// Payload of the `OpCreateUserEvent` instruction.
    create_user_event: struct {
        /// The `OpCreateUserEvent` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpIsValidEvent` instruction.
    is_valid_event: struct {
        /// The `OpIsValidEvent` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        event: types.Id,
    },
    /// Payload of the `OpSetUserEventStatus` instruction.
    set_user_event_status: struct {
        /// The `OpSetUserEventStatus` instruction operands.
        event: types.Id,
        status: types.Id,
    },
    /// Payload of the `OpCaptureEventProfilingInfo` instruction.
    capture_event_profiling_info: struct {
        /// The `OpCaptureEventProfilingInfo` instruction operands.
        event: types.Id,
        profiling_info: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGetDefaultQueue` instruction.
    get_default_queue: struct {
        /// The `OpGetDefaultQueue` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpBuildNDRange` instruction.
    build_nd_range: struct {
        /// The `OpBuildNDRange` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        global_work_size: types.Id,
        local_work_size: types.Id,
        global_work_offset: types.Id,
    },
    /// Payload of the `OpImageSparseSampleImplicitLod` instruction.
    image_sparse_sample_implicit_lod: struct {
        /// The `OpImageSparseSampleImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseSampleExplicitLod` instruction.
    image_sparse_sample_explicit_lod: struct {
        /// The `OpImageSparseSampleExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSparseSampleDrefImplicitLod` instruction.
    image_sparse_sample_dref_implicit_lod: struct {
        /// The `OpImageSparseSampleDrefImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseSampleDrefExplicitLod` instruction.
    image_sparse_sample_dref_explicit_lod: struct {
        /// The `OpImageSparseSampleDrefExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSparseSampleProjImplicitLod` instruction.
    image_sparse_sample_proj_implicit_lod: struct {
        /// The `OpImageSparseSampleProjImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseSampleProjExplicitLod` instruction.
    image_sparse_sample_proj_explicit_lod: struct {
        /// The `OpImageSparseSampleProjExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSparseSampleProjDrefImplicitLod` instruction.
    image_sparse_sample_proj_dref_implicit_lod: struct {
        /// The `OpImageSparseSampleProjDrefImplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseSampleProjDrefExplicitLod` instruction.
    image_sparse_sample_proj_dref_explicit_lod: struct {
        /// The `OpImageSparseSampleProjDrefExplicitLod` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: enums.ImageOperands,
    },
    /// Payload of the `OpImageSparseFetch` instruction.
    image_sparse_fetch: struct {
        /// The `OpImageSparseFetch` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseGather` instruction.
    image_sparse_gather: struct {
        /// The `OpImageSparseGather` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        component: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseDrefGather` instruction.
    image_sparse_dref_gather: struct {
        /// The `OpImageSparseDrefGather` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        d_ref: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpImageSparseTexelsResident` instruction.
    image_sparse_texels_resident: struct {
        /// The `OpImageSparseTexelsResident` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        resident_code: types.Id,
    },
    /// The `OpNoLine` instruction.
    OpNoLine,
    /// Payload of the `OpAtomicFlagTestAndSet` instruction.
    atomic_flag_test_and_set: struct {
        /// The `OpAtomicFlagTestAndSet` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpAtomicFlagClear` instruction.
    atomic_flag_clear: struct {
        /// The `OpAtomicFlagClear` instruction operands.
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpImageSparseRead` instruction.
    image_sparse_read: struct {
        /// The `OpImageSparseRead` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpSizeOf` instruction.
    size_of: struct {
        /// The `OpSizeOf` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpTypePipeStorage` instruction.
    type_pipe_storage: struct {
        /// The `OpTypePipeStorage` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpConstantPipeStorage` instruction.
    constant_pipe_storage: struct {
        /// The `OpConstantPipeStorage` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packet_size: u32,
        packet_alignment: u32,
        capacity: u32,
    },
    /// Payload of the `OpCreatePipeFromPipeStorage` instruction.
    create_pipe_from_pipe_storage: struct {
        /// The `OpCreatePipeFromPipeStorage` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pipe_storage: types.Id,
    },
    /// Payload of the `OpGetKernelLocalSizeForSubgroupCount` instruction.
    get_kernel_local_size_for_subgroup_count: struct {
        /// The `OpGetKernelLocalSizeForSubgroupCount` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        subgroup_count: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpGetKernelMaxNumSubgroups` instruction.
    get_kernel_max_num_subgroups: struct {
        /// The `OpGetKernelMaxNumSubgroups` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        invoke: types.Id,
        param: types.Id,
        param_size: types.Id,
        param_align: types.Id,
    },
    /// Payload of the `OpTypeNamedBarrier` instruction.
    type_named_barrier: struct {
        /// The `OpTypeNamedBarrier` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpNamedBarrierInitialize` instruction.
    named_barrier_initialize: struct {
        /// The `OpNamedBarrierInitialize` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        subgroup_count: types.Id,
    },
    /// Payload of the `OpMemoryNamedBarrier` instruction.
    memory_named_barrier: struct {
        /// The `OpMemoryNamedBarrier` instruction operands.
        named_barrier: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpModuleProcessed` instruction.
    module_processed: struct {
        /// The `OpModuleProcessed` instruction operands.
        process: []const u8,
    },
    /// Payload of the `OpExecutionModeId` instruction.
    execution_mode_id: struct {
        /// The `OpExecutionModeId` instruction operands.
        entry_point: types.Id,
        mode: enums.ExecutionMode,
    },
    /// Payload of the `OpDecorateId` instruction.
    decorate_id: struct {
        /// The `OpDecorateId` instruction operands.
        target: types.Id,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpGroupNonUniformElect` instruction.
    group_non_uniform_elect: struct {
        /// The `OpGroupNonUniformElect` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
    },
    /// Payload of the `OpGroupNonUniformAll` instruction.
    group_non_uniform_all: struct {
        /// The `OpGroupNonUniformAll` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupNonUniformAny` instruction.
    group_non_uniform_any: struct {
        /// The `OpGroupNonUniformAny` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupNonUniformAllEqual` instruction.
    group_non_uniform_all_equal: struct {
        /// The `OpGroupNonUniformAllEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBroadcast` instruction.
    group_non_uniform_broadcast: struct {
        /// The `OpGroupNonUniformBroadcast` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        invocation_id: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBroadcastFirst` instruction.
    group_non_uniform_broadcast_first: struct {
        /// The `OpGroupNonUniformBroadcastFirst` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBallot` instruction.
    group_non_uniform_ballot: struct {
        /// The `OpGroupNonUniformBallot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupNonUniformInverseBallot` instruction.
    group_non_uniform_inverse_ballot: struct {
        /// The `OpGroupNonUniformInverseBallot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBallotBitExtract` instruction.
    group_non_uniform_ballot_bit_extract: struct {
        /// The `OpGroupNonUniformBallotBitExtract` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBallotBitCount` instruction.
    group_non_uniform_ballot_bit_count: struct {
        /// The `OpGroupNonUniformBallotBitCount` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBallotFindLSB` instruction.
    group_non_uniform_ballot_find_lsb: struct {
        /// The `OpGroupNonUniformBallotFindLSB` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformBallotFindMSB` instruction.
    group_non_uniform_ballot_find_msb: struct {
        /// The `OpGroupNonUniformBallotFindMSB` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGroupNonUniformShuffle` instruction.
    group_non_uniform_shuffle: struct {
        /// The `OpGroupNonUniformShuffle` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        invocation_id: types.Id,
    },
    /// Payload of the `OpGroupNonUniformShuffleXor` instruction.
    group_non_uniform_shuffle_xor: struct {
        /// The `OpGroupNonUniformShuffleXor` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        mask: types.Id,
    },
    /// Payload of the `OpGroupNonUniformShuffleUp` instruction.
    group_non_uniform_shuffle_up: struct {
        /// The `OpGroupNonUniformShuffleUp` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        delta: types.Id,
    },
    /// Payload of the `OpGroupNonUniformShuffleDown` instruction.
    group_non_uniform_shuffle_down: struct {
        /// The `OpGroupNonUniformShuffleDown` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        delta: types.Id,
    },
    /// Payload of the `OpGroupNonUniformIAdd` instruction.
    group_non_uniform_i_add: struct {
        /// The `OpGroupNonUniformIAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformFAdd` instruction.
    group_non_uniform_f_add: struct {
        /// The `OpGroupNonUniformFAdd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformIMul` instruction.
    group_non_uniform_i_mul: struct {
        /// The `OpGroupNonUniformIMul` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformFMul` instruction.
    group_non_uniform_f_mul: struct {
        /// The `OpGroupNonUniformFMul` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformSMin` instruction.
    group_non_uniform_s_min: struct {
        /// The `OpGroupNonUniformSMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformUMin` instruction.
    group_non_uniform_u_min: struct {
        /// The `OpGroupNonUniformUMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformFMin` instruction.
    group_non_uniform_f_min: struct {
        /// The `OpGroupNonUniformFMin` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformSMax` instruction.
    group_non_uniform_s_max: struct {
        /// The `OpGroupNonUniformSMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformUMax` instruction.
    group_non_uniform_u_max: struct {
        /// The `OpGroupNonUniformUMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformFMax` instruction.
    group_non_uniform_f_max: struct {
        /// The `OpGroupNonUniformFMax` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformBitwiseAnd` instruction.
    group_non_uniform_bitwise_and: struct {
        /// The `OpGroupNonUniformBitwiseAnd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformBitwiseOr` instruction.
    group_non_uniform_bitwise_or: struct {
        /// The `OpGroupNonUniformBitwiseOr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformBitwiseXor` instruction.
    group_non_uniform_bitwise_xor: struct {
        /// The `OpGroupNonUniformBitwiseXor` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformLogicalAnd` instruction.
    group_non_uniform_logical_and: struct {
        /// The `OpGroupNonUniformLogicalAnd` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformLogicalOr` instruction.
    group_non_uniform_logical_or: struct {
        /// The `OpGroupNonUniformLogicalOr` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformLogicalXor` instruction.
    group_non_uniform_logical_xor: struct {
        /// The `OpGroupNonUniformLogicalXor` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        value: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpGroupNonUniformQuadBroadcast` instruction.
    group_non_uniform_quad_broadcast: struct {
        /// The `OpGroupNonUniformQuadBroadcast` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpGroupNonUniformQuadSwap` instruction.
    group_non_uniform_quad_swap: struct {
        /// The `OpGroupNonUniformQuadSwap` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        direction: types.Id,
    },
    /// Payload of the `OpCopyLogical` instruction.
    copy_logical: struct {
        /// The `OpCopyLogical` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpPtrEqual` instruction.
    ptr_equal: struct {
        /// The `OpPtrEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpPtrNotEqual` instruction.
    ptr_not_equal: struct {
        /// The `OpPtrNotEqual` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpPtrDiff` instruction.
    ptr_diff: struct {
        /// The `OpPtrDiff` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpColorAttachmentReadEXT` instruction.
    color_attachment_read_ext: struct {
        /// The `OpColorAttachmentReadEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        attachment: types.Id,
        sample: ?types.Id = null,
    },
    /// Payload of the `OpDepthAttachmentReadEXT` instruction.
    depth_attachment_read_ext: struct {
        /// The `OpDepthAttachmentReadEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sample: ?types.Id = null,
    },
    /// Payload of the `OpStencilAttachmentReadEXT` instruction.
    stencil_attachment_read_ext: struct {
        /// The `OpStencilAttachmentReadEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sample: ?types.Id = null,
    },
    /// Payload of the `OpTypeTensorARM` instruction.
    type_tensor_arm: struct {
        /// The `OpTypeTensorARM` instruction operands.
        id_result: types.Id,
        element_type: types.Id,
        rank: ?types.Id = null,
        shape: ?types.Id = null,
    },
    /// Payload of the `OpTensorReadARM` instruction.
    tensor_read_arm: struct {
        /// The `OpTensorReadARM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor: types.Id,
        coordinates: types.Id,
        tensor_operands: ?enums.TensorOperands = null,
    },
    /// Payload of the `OpTensorWriteARM` instruction.
    tensor_write_arm: struct {
        /// The `OpTensorWriteARM` instruction operands.
        tensor: types.Id,
        coordinates: types.Id,
        object: types.Id,
        tensor_operands: ?enums.TensorOperands = null,
    },
    /// Payload of the `OpTensorQuerySizeARM` instruction.
    tensor_query_size_arm: struct {
        /// The `OpTensorQuerySizeARM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor: types.Id,
        dimension: types.Id,
    },
    /// Payload of the `OpGraphConstantARM` instruction.
    graph_constant_arm: struct {
        /// The `OpGraphConstantARM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        graph_constant_id: u32,
    },
    /// Payload of the `OpGraphEntryPointARM` instruction.
    graph_entry_point_arm: struct {
        /// The `OpGraphEntryPointARM` instruction operands.
        graph: types.Id,
        name: []const u8,
        interface: []const types.Id = &.{},
    },
    /// Payload of the `OpGraphARM` instruction.
    graph_arm: struct {
        /// The `OpGraphARM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpGraphInputARM` instruction.
    graph_input_arm: struct {
        /// The `OpGraphInputARM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input_index: types.Id,
        element_index: []const types.Id = &.{},
    },
    /// Payload of the `OpGraphSetOutputARM` instruction.
    graph_set_output_arm: struct {
        /// The `OpGraphSetOutputARM` instruction operands.
        value: types.Id,
        output_index: types.Id,
        element_index: []const types.Id = &.{},
    },
    /// The `OpGraphEndARM` instruction.
    OpGraphEndARM,
    /// Payload of the `OpTypeGraphARM` instruction.
    type_graph_arm: struct {
        /// The `OpTypeGraphARM` instruction operands.
        id_result: types.Id,
        num_inputs: u32,
        in_out_types: []const types.Id = &.{},
    },
    /// Payload of the `OpBitcastExtractEXT` instruction.
    bitcast_extract_ext: struct {
        /// The `OpBitcastExtractEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        offset: types.Id,
    },
    /// The `OpTerminateInvocation` instruction.
    OpTerminateInvocation,
    /// Payload of the `OpTypeUntypedPointerKHR` instruction.
    type_untyped_pointer_khr: struct {
        /// The `OpTypeUntypedPointerKHR` instruction operands.
        id_result: types.Id,
        storage_class: enums.StorageClass,
    },
    /// Payload of the `OpUntypedVariableKHR` instruction.
    untyped_variable_khr: struct {
        /// The `OpUntypedVariableKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        storage_class: enums.StorageClass,
        data_type: ?types.Id = null,
        initializer: ?types.Id = null,
    },
    /// Payload of the `OpUntypedAccessChainKHR` instruction.
    untyped_access_chain_khr: struct {
        /// The `OpUntypedAccessChainKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base_type: types.Id,
        base: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpUntypedInBoundsAccessChainKHR` instruction.
    untyped_in_bounds_access_chain_khr: struct {
        /// The `OpUntypedInBoundsAccessChainKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base_type: types.Id,
        base: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpSubgroupBallotKHR` instruction.
    subgroup_ballot_khr: struct {
        /// The `OpSubgroupBallotKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpSubgroupFirstInvocationKHR` instruction.
    subgroup_first_invocation_khr: struct {
        /// The `OpSubgroupFirstInvocationKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpUntypedPtrAccessChainKHR` instruction.
    untyped_ptr_access_chain_khr: struct {
        /// The `OpUntypedPtrAccessChainKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base_type: types.Id,
        base: types.Id,
        element: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpUntypedInBoundsPtrAccessChainKHR` instruction.
    untyped_in_bounds_ptr_access_chain_khr: struct {
        /// The `OpUntypedInBoundsPtrAccessChainKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base_type: types.Id,
        base: types.Id,
        element: types.Id,
        indexes: []const types.Id = &.{},
    },
    /// Payload of the `OpUntypedArrayLengthKHR` instruction.
    untyped_array_length_khr: struct {
        /// The `OpUntypedArrayLengthKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        structure: types.Id,
        pointer: types.Id,
        array_member: u32,
    },
    /// Payload of the `OpUntypedPrefetchKHR` instruction.
    untyped_prefetch_khr: struct {
        /// The `OpUntypedPrefetchKHR` instruction operands.
        pointer_type: types.Id,
        num_bytes: types.Id,
        rw: ?types.Id = null,
        locality: ?types.Id = null,
        cache_type: ?types.Id = null,
    },
    /// Payload of the `OpFmaKHR` instruction.
    fma_khr: struct {
        /// The `OpFmaKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
        operand_3: types.Id,
    },
    /// Payload of the `OpSubgroupAllKHR` instruction.
    subgroup_all_khr: struct {
        /// The `OpSubgroupAllKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpSubgroupAnyKHR` instruction.
    subgroup_any_khr: struct {
        /// The `OpSubgroupAnyKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpSubgroupAllEqualKHR` instruction.
    subgroup_all_equal_khr: struct {
        /// The `OpSubgroupAllEqualKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupNonUniformRotateKHR` instruction.
    group_non_uniform_rotate_khr: struct {
        /// The `OpGroupNonUniformRotateKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        value: types.Id,
        delta: types.Id,
        cluster_size: ?types.Id = null,
    },
    /// Payload of the `OpSubgroupReadInvocationKHR` instruction.
    subgroup_read_invocation_khr: struct {
        /// The `OpSubgroupReadInvocationKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpExtInstWithForwardRefsKHR` instruction.
    ext_inst_with_forward_refs_khr: struct {
        /// The `OpExtInstWithForwardRefsKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        set: types.Id,
        instruction: u32,
        operand_1_operand_2: []const types.Id = &.{},
    },
    /// Payload of the `OpUntypedGroupAsyncCopyKHR` instruction.
    untyped_group_async_copy_khr: struct {
        /// The `OpUntypedGroupAsyncCopyKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        destination: types.Id,
        source: types.Id,
        element_num_bytes: types.Id,
        num_elements: types.Id,
        stride: types.Id,
        event: types.Id,
        destination_memory_operands: ?enums.MemoryAccess = null,
        source_memory_operands: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpTraceRayKHR` instruction.
    trace_ray_khr: struct {
        /// The `OpTraceRayKHR` instruction operands.
        accel: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpExecuteCallableKHR` instruction.
    execute_callable_khr: struct {
        /// The `OpExecuteCallableKHR` instruction operands.
        sbt_index: types.Id,
        callable_data: types.Id,
    },
    /// Payload of the `OpConvertUToAccelerationStructureKHR` instruction.
    convert_u_to_acceleration_structure_khr: struct {
        /// The `OpConvertUToAccelerationStructureKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        accel: types.Id,
    },
    /// The `OpIgnoreIntersectionKHR` instruction.
    OpIgnoreIntersectionKHR,
    /// The `OpTerminateRayKHR` instruction.
    OpTerminateRayKHR,
    /// Payload of the `OpSDot` instruction.
    s_dot: struct {
        /// The `OpSDot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpUDot` instruction.
    u_dot: struct {
        /// The `OpUDot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpSUDot` instruction.
    su_dot: struct {
        /// The `OpSUDot` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpSDotAccSat` instruction.
    s_dot_acc_sat: struct {
        /// The `OpSDotAccSat` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpUDotAccSat` instruction.
    u_dot_acc_sat: struct {
        /// The `OpUDotAccSat` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpSUDotAccSat` instruction.
    su_dot_acc_sat: struct {
        /// The `OpSUDotAccSat` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
        packed_vector_format: ?enums.PackedVectorFormat = null,
    },
    /// Payload of the `OpTypeCooperativeMatrixKHR` instruction.
    type_cooperative_matrix_khr: struct {
        /// The `OpTypeCooperativeMatrixKHR` instruction operands.
        id_result: types.Id,
        component_type: types.Id,
        scope: types.Id,
        rows: types.Id,
        columns: types.Id,
        use: types.Id,
    },
    /// Payload of the `OpCooperativeMatrixLoadKHR` instruction.
    cooperative_matrix_load_khr: struct {
        /// The `OpCooperativeMatrixLoadKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory_layout: types.Id,
        stride: ?types.Id = null,
        memory_operand: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCooperativeMatrixStoreKHR` instruction.
    cooperative_matrix_store_khr: struct {
        /// The `OpCooperativeMatrixStoreKHR` instruction operands.
        pointer: types.Id,
        object: types.Id,
        memory_layout: types.Id,
        stride: ?types.Id = null,
        memory_operand: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCooperativeMatrixMulAddKHR` instruction.
    cooperative_matrix_mul_add_khr: struct {
        /// The `OpCooperativeMatrixMulAddKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        b: types.Id,
        c: types.Id,
        cooperative_matrix_operands: ?enums.CooperativeMatrixOperands = null,
    },
    /// Payload of the `OpCooperativeMatrixLengthKHR` instruction.
    cooperative_matrix_length_khr: struct {
        /// The `OpCooperativeMatrixLengthKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        type_: types.Id,
    },
    /// Payload of the `OpConstantCompositeReplicateEXT` instruction.
    constant_composite_replicate_ext: struct {
        /// The `OpConstantCompositeReplicateEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpSpecConstantCompositeReplicateEXT` instruction.
    spec_constant_composite_replicate_ext: struct {
        /// The `OpSpecConstantCompositeReplicateEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpCompositeConstructReplicateEXT` instruction.
    composite_construct_replicate_ext: struct {
        /// The `OpCompositeConstructReplicateEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpTypeRayQueryKHR` instruction.
    type_ray_query_khr: struct {
        /// The `OpTypeRayQueryKHR` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpRayQueryInitializeKHR` instruction.
    ray_query_initialize_khr: struct {
        /// The `OpRayQueryInitializeKHR` instruction operands.
        ray_query: types.Id,
        accel: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        ray_origin: types.Id,
        ray_t_min: types.Id,
        ray_direction: types.Id,
        ray_t_max: types.Id,
    },
    /// Payload of the `OpRayQueryTerminateKHR` instruction.
    ray_query_terminate_khr: struct {
        /// The `OpRayQueryTerminateKHR` instruction operands.
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGenerateIntersectionKHR` instruction.
    ray_query_generate_intersection_khr: struct {
        /// The `OpRayQueryGenerateIntersectionKHR` instruction operands.
        ray_query: types.Id,
        hit_t: types.Id,
    },
    /// Payload of the `OpRayQueryConfirmIntersectionKHR` instruction.
    ray_query_confirm_intersection_khr: struct {
        /// The `OpRayQueryConfirmIntersectionKHR` instruction operands.
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryProceedKHR` instruction.
    ray_query_proceed_khr: struct {
        /// The `OpRayQueryProceedKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionTypeKHR` instruction.
    ray_query_get_intersection_type_khr: struct {
        /// The `OpRayQueryGetIntersectionTypeKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpImageSampleWeightedQCOM` instruction.
    image_sample_weighted_qcom: struct {
        /// The `OpImageSampleWeightedQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        texture: types.Id,
        coordinates: types.Id,
        weights: types.Id,
    },
    /// Payload of the `OpImageBoxFilterQCOM` instruction.
    image_box_filter_qcom: struct {
        /// The `OpImageBoxFilterQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        texture: types.Id,
        coordinates: types.Id,
        box_size: types.Id,
    },
    /// Payload of the `OpImageBlockMatchSSDQCOM` instruction.
    image_block_match_ssdqcom: struct {
        /// The `OpImageBlockMatchSSDQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target: types.Id,
        target_coordinates: types.Id,
        reference: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpImageBlockMatchSADQCOM` instruction.
    image_block_match_sadqcom: struct {
        /// The `OpImageBlockMatchSADQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target: types.Id,
        target_coordinates: types.Id,
        reference: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpBitCastArrayQCOM` instruction.
    bit_cast_array_qcom: struct {
        /// The `OpBitCastArrayQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        source_array: types.Id,
    },
    /// Payload of the `OpImageBlockMatchWindowSSDQCOM` instruction.
    image_block_match_window_ssdqcom: struct {
        /// The `OpImageBlockMatchWindowSSDQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target_sampled_image: types.Id,
        target_coordinates: types.Id,
        reference_sampled_image: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpImageBlockMatchWindowSADQCOM` instruction.
    image_block_match_window_sadqcom: struct {
        /// The `OpImageBlockMatchWindowSADQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target_sampled_image: types.Id,
        target_coordinates: types.Id,
        reference_sampled_image: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpImageBlockMatchGatherSSDQCOM` instruction.
    image_block_match_gather_ssdqcom: struct {
        /// The `OpImageBlockMatchGatherSSDQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target_sampled_image: types.Id,
        target_coordinates: types.Id,
        reference_sampled_image: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpImageBlockMatchGatherSADQCOM` instruction.
    image_block_match_gather_sadqcom: struct {
        /// The `OpImageBlockMatchGatherSADQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target_sampled_image: types.Id,
        target_coordinates: types.Id,
        reference_sampled_image: types.Id,
        reference_coordinates: types.Id,
        block_size: types.Id,
    },
    /// Payload of the `OpBFloat16MulAddQCOM` instruction.
    b_float16_mul_add_qcom: struct {
        /// The `OpBFloat16MulAddQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
        operand_3: types.Id,
    },
    /// Payload of the `OpImageVectorReadQCOM` instruction.
    image_vector_read_qcom: struct {
        /// The `OpImageVectorReadQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        texture_sampled_image: types.Id,
        coordinate: types.Id,
        component_id: types.Id,
        shape: enums.AccessShape,
    },
    /// Payload of the `OpImageVectorWriteQCOM` instruction.
    image_vector_write_qcom: struct {
        /// The `OpImageVectorWriteQCOM` instruction operands.
        image: types.Id,
        coordinate: types.Id,
        shape: enums.AccessShape,
        format: enums.ImageFormat,
        value_0: types.Id,
        value_1: types.Id,
    },
    /// Payload of the `OpCompositeConstructCoopMatQCOM` instruction.
    composite_construct_coop_mat_qcom: struct {
        /// The `OpCompositeConstructCoopMatQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        source_array: types.Id,
    },
    /// Payload of the `OpCompositeExtractCoopMatQCOM` instruction.
    composite_extract_coop_mat_qcom: struct {
        /// The `OpCompositeExtractCoopMatQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        source_cooperative_matrix: types.Id,
    },
    /// Payload of the `OpExtractSubArrayQCOM` instruction.
    extract_sub_array_qcom: struct {
        /// The `OpExtractSubArrayQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        source_array: types.Id,
        index: types.Id,
    },
    /// Payload of the `OpImageGatherQCOM` instruction.
    image_gather_qcom: struct {
        /// The `OpImageGatherQCOM` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        component: types.Id,
        mode: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpGroupIAddNonUniformAMD` instruction.
    group_i_add_non_uniform_amd: struct {
        /// The `OpGroupIAddNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFAddNonUniformAMD` instruction.
    group_f_add_non_uniform_amd: struct {
        /// The `OpGroupFAddNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFMinNonUniformAMD` instruction.
    group_f_min_non_uniform_amd: struct {
        /// The `OpGroupFMinNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupUMinNonUniformAMD` instruction.
    group_u_min_non_uniform_amd: struct {
        /// The `OpGroupUMinNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupSMinNonUniformAMD` instruction.
    group_s_min_non_uniform_amd: struct {
        /// The `OpGroupSMinNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFMaxNonUniformAMD` instruction.
    group_f_max_non_uniform_amd: struct {
        /// The `OpGroupFMaxNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupUMaxNonUniformAMD` instruction.
    group_u_max_non_uniform_amd: struct {
        /// The `OpGroupUMaxNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupSMaxNonUniformAMD` instruction.
    group_s_max_non_uniform_amd: struct {
        /// The `OpGroupSMaxNonUniformAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpFragmentMaskFetchAMD` instruction.
    fragment_mask_fetch_amd: struct {
        /// The `OpFragmentMaskFetchAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
    },
    /// Payload of the `OpFragmentFetchAMD` instruction.
    fragment_fetch_amd: struct {
        /// The `OpFragmentFetchAMD` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        fragment_index: types.Id,
    },
    /// Payload of the `OpReadClockKHR` instruction.
    read_clock_khr: struct {
        /// The `OpReadClockKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        scope: types.Id,
    },
    /// Payload of the `OpAllocateNodePayloadsAMDX` instruction.
    allocate_node_payloads_amdx: struct {
        /// The `OpAllocateNodePayloadsAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        visibility: types.Id,
        payload_count: types.Id,
        node_index: types.Id,
    },
    /// Payload of the `OpEnqueueNodePayloadsAMDX` instruction.
    enqueue_node_payloads_amdx: struct {
        /// The `OpEnqueueNodePayloadsAMDX` instruction operands.
        payload_array: types.Id,
    },
    /// Payload of the `OpTypeNodePayloadArrayAMDX` instruction.
    type_node_payload_array_amdx: struct {
        /// The `OpTypeNodePayloadArrayAMDX` instruction operands.
        id_result: types.Id,
        payload_type: types.Id,
    },
    /// Payload of the `OpFinishWritingNodePayloadAMDX` instruction.
    finish_writing_node_payload_amdx: struct {
        /// The `OpFinishWritingNodePayloadAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpNodePayloadArrayLengthAMDX` instruction.
    node_payload_array_length_amdx: struct {
        /// The `OpNodePayloadArrayLengthAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload_array: types.Id,
    },
    /// Payload of the `OpIsNodePayloadValidAMDX` instruction.
    is_node_payload_valid_amdx: struct {
        /// The `OpIsNodePayloadValidAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload_type: types.Id,
        node_index: types.Id,
    },
    /// Payload of the `OpConstantStringAMDX` instruction.
    constant_string_amdx: struct {
        /// The `OpConstantStringAMDX` instruction operands.
        id_result: types.Id,
        literal_string: []const u8,
    },
    /// Payload of the `OpSpecConstantStringAMDX` instruction.
    spec_constant_string_amdx: struct {
        /// The `OpSpecConstantStringAMDX` instruction operands.
        id_result: types.Id,
        literal_string: []const u8,
    },
    /// Payload of the `OpGroupNonUniformQuadAllKHR` instruction.
    group_non_uniform_quad_all_khr: struct {
        /// The `OpGroupNonUniformQuadAllKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpGroupNonUniformQuadAnyKHR` instruction.
    group_non_uniform_quad_any_khr: struct {
        /// The `OpGroupNonUniformQuadAnyKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        predicate: types.Id,
    },
    /// Payload of the `OpTypeBufferEXT` instruction.
    type_buffer_ext: struct {
        /// The `OpTypeBufferEXT` instruction operands.
        id_result: types.Id,
        storage_class: enums.StorageClass,
    },
    /// Payload of the `OpBufferPointerEXT` instruction.
    buffer_pointer_ext: struct {
        /// The `OpBufferPointerEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        buffer: types.Id,
    },
    /// Payload of the `OpAbortKHR` instruction.
    abort_khr: struct {
        /// The `OpAbortKHR` instruction operands.
        message_type: types.Id,
        message: types.Id,
    },
    /// Payload of the `OpUntypedImageTexelPointerEXT` instruction.
    untyped_image_texel_pointer_ext: struct {
        /// The `OpUntypedImageTexelPointerEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image_type: types.Id,
        image: types.Id,
        coordinate: types.Id,
        sample: types.Id,
    },
    /// Payload of the `OpMemberDecorateIdEXT` instruction.
    member_decorate_id_ext: struct {
        /// The `OpMemberDecorateIdEXT` instruction operands.
        structure_type: types.Id,
        member: u32,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpConstantSizeOfEXT` instruction.
    constant_size_of_ext: struct {
        /// The `OpConstantSizeOfEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        type_: types.Id,
    },
    /// Payload of the `OpConstantDataKHR` instruction.
    constant_data_khr: struct {
        /// The `OpConstantDataKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        data: []const u32 = &.{},
    },
    /// Payload of the `OpSpecConstantDataKHR` instruction.
    spec_constant_data_khr: struct {
        /// The `OpSpecConstantDataKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        data: []const u32 = &.{},
    },
    /// Payload of the `OpPoisonKHR` instruction.
    poison_khr: struct {
        /// The `OpPoisonKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpFreezeKHR` instruction.
    freeze_khr: struct {
        /// The `OpFreezeKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpGetInstanceCustomIndexAtLevelAMDX` instruction.
    get_instance_custom_index_at_level_amdx: struct {
        /// The `OpGetInstanceCustomIndexAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpGetInstanceIdAtLevelAMDX` instruction.
    get_instance_id_at_level_amdx: struct {
        /// The `OpGetInstanceIdAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpGetObjectToWorldAtLevelAMDX` instruction.
    get_object_to_world_at_level_amdx: struct {
        /// The `OpGetObjectToWorldAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpGetWorldToObjectAtLevelAMDX` instruction.
    get_world_to_object_at_level_amdx: struct {
        /// The `OpGetWorldToObjectAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceLevelAMDX` instruction.
    ray_query_get_intersection_instance_level_amdx: struct {
        /// The `OpRayQueryGetIntersectionInstanceLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceCustomIndexAtLevelAMDX` instruction.
    ray_query_get_intersection_instance_custom_index_at_level_amdx: struct {
        /// The `OpRayQueryGetIntersectionInstanceCustomIndexAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceIdAtLevelAMDX` instruction.
    ray_query_get_intersection_instance_id_at_level_amdx: struct {
        /// The `OpRayQueryGetIntersectionInstanceIdAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionObjectToWorldAtLevelAMDX` instruction.
    ray_query_get_intersection_object_to_world_at_level_amdx: struct {
        /// The `OpRayQueryGetIntersectionObjectToWorldAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionWorldToObjectAtLevelAMDX` instruction.
    ray_query_get_intersection_world_to_object_at_level_amdx: struct {
        /// The `OpRayQueryGetIntersectionWorldToObjectAtLevelAMDX` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
        level: types.Id,
    },
    /// Payload of the `OpHitObjectRecordHitMotionNV` instruction.
    hit_object_record_hit_motion_nv: struct {
        /// The `OpHitObjectRecordHitMotionNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        instance_id: types.Id,
        primitive_id: types.Id,
        geometry_index: types.Id,
        hit_kind: types.Id,
        sbt_record_offset: types.Id,
        sbt_record_stride: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        current_time: types.Id,
        hit_object_attributes: types.Id,
    },
    /// Payload of the `OpHitObjectRecordHitWithIndexMotionNV` instruction.
    hit_object_record_hit_with_index_motion_nv: struct {
        /// The `OpHitObjectRecordHitWithIndexMotionNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        instance_id: types.Id,
        primitive_id: types.Id,
        geometry_index: types.Id,
        hit_kind: types.Id,
        sbt_record_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        current_time: types.Id,
        hit_object_attributes: types.Id,
    },
    /// Payload of the `OpHitObjectRecordMissMotionNV` instruction.
    hit_object_record_miss_motion_nv: struct {
        /// The `OpHitObjectRecordMissMotionNV` instruction operands.
        hit_object: types.Id,
        sbt_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        current_time: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldToObjectNV` instruction.
    hit_object_get_world_to_object_nv: struct {
        /// The `OpHitObjectGetWorldToObjectNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectToWorldNV` instruction.
    hit_object_get_object_to_world_nv: struct {
        /// The `OpHitObjectGetObjectToWorldNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectRayDirectionNV` instruction.
    hit_object_get_object_ray_direction_nv: struct {
        /// The `OpHitObjectGetObjectRayDirectionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectRayOriginNV` instruction.
    hit_object_get_object_ray_origin_nv: struct {
        /// The `OpHitObjectGetObjectRayOriginNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectTraceRayMotionNV` instruction.
    hit_object_trace_ray_motion_nv: struct {
        /// The `OpHitObjectTraceRayMotionNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cullmask: types.Id,
        sbt_record_offset: types.Id,
        sbt_record_stride: types.Id,
        miss_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        time: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectGetShaderRecordBufferHandleNV` instruction.
    hit_object_get_shader_record_buffer_handle_nv: struct {
        /// The `OpHitObjectGetShaderRecordBufferHandleNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetShaderBindingTableRecordIndexNV` instruction.
    hit_object_get_shader_binding_table_record_index_nv: struct {
        /// The `OpHitObjectGetShaderBindingTableRecordIndexNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectRecordEmptyNV` instruction.
    hit_object_record_empty_nv: struct {
        /// The `OpHitObjectRecordEmptyNV` instruction operands.
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectTraceRayNV` instruction.
    hit_object_trace_ray_nv: struct {
        /// The `OpHitObjectTraceRayNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cullmask: types.Id,
        sbt_record_offset: types.Id,
        sbt_record_stride: types.Id,
        miss_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectRecordHitNV` instruction.
    hit_object_record_hit_nv: struct {
        /// The `OpHitObjectRecordHitNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        instance_id: types.Id,
        primitive_id: types.Id,
        geometry_index: types.Id,
        hit_kind: types.Id,
        sbt_record_offset: types.Id,
        sbt_record_stride: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        hit_object_attributes: types.Id,
    },
    /// Payload of the `OpHitObjectRecordHitWithIndexNV` instruction.
    hit_object_record_hit_with_index_nv: struct {
        /// The `OpHitObjectRecordHitWithIndexNV` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        instance_id: types.Id,
        primitive_id: types.Id,
        geometry_index: types.Id,
        hit_kind: types.Id,
        sbt_record_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
        hit_object_attributes: types.Id,
    },
    /// Payload of the `OpHitObjectRecordMissNV` instruction.
    hit_object_record_miss_nv: struct {
        /// The `OpHitObjectRecordMissNV` instruction operands.
        hit_object: types.Id,
        sbt_index: types.Id,
        origin: types.Id,
        t_min: types.Id,
        direction: types.Id,
        t_max: types.Id,
    },
    /// Payload of the `OpHitObjectExecuteShaderNV` instruction.
    hit_object_execute_shader_nv: struct {
        /// The `OpHitObjectExecuteShaderNV` instruction operands.
        hit_object: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectGetCurrentTimeNV` instruction.
    hit_object_get_current_time_nv: struct {
        /// The `OpHitObjectGetCurrentTimeNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetAttributesNV` instruction.
    hit_object_get_attributes_nv: struct {
        /// The `OpHitObjectGetAttributesNV` instruction operands.
        hit_object: types.Id,
        hit_object_attribute: types.Id,
    },
    /// Payload of the `OpHitObjectGetHitKindNV` instruction.
    hit_object_get_hit_kind_nv: struct {
        /// The `OpHitObjectGetHitKindNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetPrimitiveIndexNV` instruction.
    hit_object_get_primitive_index_nv: struct {
        /// The `OpHitObjectGetPrimitiveIndexNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetGeometryIndexNV` instruction.
    hit_object_get_geometry_index_nv: struct {
        /// The `OpHitObjectGetGeometryIndexNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetInstanceIdNV` instruction.
    hit_object_get_instance_id_nv: struct {
        /// The `OpHitObjectGetInstanceIdNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetInstanceCustomIndexNV` instruction.
    hit_object_get_instance_custom_index_nv: struct {
        /// The `OpHitObjectGetInstanceCustomIndexNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldRayDirectionNV` instruction.
    hit_object_get_world_ray_direction_nv: struct {
        /// The `OpHitObjectGetWorldRayDirectionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldRayOriginNV` instruction.
    hit_object_get_world_ray_origin_nv: struct {
        /// The `OpHitObjectGetWorldRayOriginNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetRayTMaxNV` instruction.
    hit_object_get_ray_t_max_nv: struct {
        /// The `OpHitObjectGetRayTMaxNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetRayTMinNV` instruction.
    hit_object_get_ray_t_min_nv: struct {
        /// The `OpHitObjectGetRayTMinNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsEmptyNV` instruction.
    hit_object_is_empty_nv: struct {
        /// The `OpHitObjectIsEmptyNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsHitNV` instruction.
    hit_object_is_hit_nv: struct {
        /// The `OpHitObjectIsHitNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsMissNV` instruction.
    hit_object_is_miss_nv: struct {
        /// The `OpHitObjectIsMissNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpReorderThreadWithHitObjectNV` instruction.
    reorder_thread_with_hit_object_nv: struct {
        /// The `OpReorderThreadWithHitObjectNV` instruction operands.
        hit_object: types.Id,
        hint: ?types.Id = null,
        bits: ?types.Id = null,
    },
    /// Payload of the `OpReorderThreadWithHintNV` instruction.
    reorder_thread_with_hint_nv: struct {
        /// The `OpReorderThreadWithHintNV` instruction operands.
        hint: types.Id,
        bits: types.Id,
    },
    /// Payload of the `OpTypeHitObjectNV` instruction.
    type_hit_object_nv: struct {
        /// The `OpTypeHitObjectNV` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpImageSampleFootprintNV` instruction.
    image_sample_footprint_nv: struct {
        /// The `OpImageSampleFootprintNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sampled_image: types.Id,
        coordinate: types.Id,
        granularity: types.Id,
        coarse: types.Id,
        image_operands: ?enums.ImageOperands = null,
    },
    /// Payload of the `OpTypeVectorIdEXT` instruction.
    type_vector_id_ext: struct {
        /// The `OpTypeVectorIdEXT` instruction operands.
        id_result: types.Id,
        component_type: types.Id,
        component_count: types.Id,
    },
    /// Payload of the `OpCooperativeVectorMatrixMulNV` instruction.
    cooperative_vector_matrix_mul_nv: struct {
        /// The `OpCooperativeVectorMatrixMulNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        input_interpretation: types.Id,
        matrix: types.Id,
        matrix_offset: types.Id,
        matrix_interpretation: types.Id,
        m: types.Id,
        k: types.Id,
        memory_layout: types.Id,
        transpose: types.Id,
        matrix_stride: ?types.Id = null,
        cooperative_matrix_operands: ?enums.CooperativeMatrixOperands = null,
    },
    /// Payload of the `OpCooperativeVectorOuterProductAccumulateNV` instruction.
    cooperative_vector_outer_product_accumulate_nv: struct {
        /// The `OpCooperativeVectorOuterProductAccumulateNV` instruction operands.
        pointer: types.Id,
        offset: types.Id,
        a: types.Id,
        b: types.Id,
        memory_layout: types.Id,
        matrix_interpretation: types.Id,
        matrix_stride: ?types.Id = null,
    },
    /// Payload of the `OpCooperativeVectorReduceSumAccumulateNV` instruction.
    cooperative_vector_reduce_sum_accumulate_nv: struct {
        /// The `OpCooperativeVectorReduceSumAccumulateNV` instruction operands.
        pointer: types.Id,
        offset: types.Id,
        v: types.Id,
    },
    /// Payload of the `OpCooperativeVectorMatrixMulAddNV` instruction.
    cooperative_vector_matrix_mul_add_nv: struct {
        /// The `OpCooperativeVectorMatrixMulAddNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        input_interpretation: types.Id,
        matrix: types.Id,
        matrix_offset: types.Id,
        matrix_interpretation: types.Id,
        bias: types.Id,
        bias_offset: types.Id,
        bias_interpretation: types.Id,
        m: types.Id,
        k: types.Id,
        memory_layout: types.Id,
        transpose: types.Id,
        matrix_stride: ?types.Id = null,
        cooperative_matrix_operands: ?enums.CooperativeMatrixOperands = null,
    },
    /// Payload of the `OpCooperativeMatrixConvertUseEXT` instruction.
    cooperative_matrix_convert_use_ext: struct {
        /// The `OpCooperativeMatrixConvertUseEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
    },
    /// Payload of the `OpEmitMeshTasksEXT` instruction.
    emit_mesh_tasks_ext: struct {
        /// The `OpEmitMeshTasksEXT` instruction operands.
        group_count_x: types.Id,
        group_count_y: types.Id,
        group_count_z: types.Id,
        payload: ?types.Id = null,
    },
    /// Payload of the `OpSetMeshOutputsEXT` instruction.
    set_mesh_outputs_ext: struct {
        /// The `OpSetMeshOutputsEXT` instruction operands.
        vertex_count: types.Id,
        primitive_count: types.Id,
    },
    /// Payload of the `OpGroupNonUniformPartitionEXT` instruction.
    group_non_uniform_partition_ext: struct {
        /// The `OpGroupNonUniformPartitionEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpWritePackedPrimitiveIndices4x8NV` instruction.
    write_packed_primitive_indices4x8_nv: struct {
        /// The `OpWritePackedPrimitiveIndices4x8NV` instruction operands.
        index_offset: types.Id,
        packed_indices: types.Id,
    },
    /// Payload of the `OpFetchMicroTriangleVertexPositionNV` instruction.
    fetch_micro_triangle_vertex_position_nv: struct {
        /// The `OpFetchMicroTriangleVertexPositionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        accel: types.Id,
        instance_id: types.Id,
        geometry_index: types.Id,
        primitive_index: types.Id,
        barycentric: types.Id,
    },
    /// Payload of the `OpFetchMicroTriangleVertexBarycentricNV` instruction.
    fetch_micro_triangle_vertex_barycentric_nv: struct {
        /// The `OpFetchMicroTriangleVertexBarycentricNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        accel: types.Id,
        instance_id: types.Id,
        geometry_index: types.Id,
        primitive_index: types.Id,
        barycentric: types.Id,
    },
    /// Payload of the `OpCooperativeVectorLoadNV` instruction.
    cooperative_vector_load_nv: struct {
        /// The `OpCooperativeVectorLoadNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        offset: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCooperativeVectorStoreNV` instruction.
    cooperative_vector_store_nv: struct {
        /// The `OpCooperativeVectorStoreNV` instruction operands.
        pointer: types.Id,
        offset: types.Id,
        object: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpHitObjectRecordFromQueryEXT` instruction.
    hit_object_record_from_query_ext: struct {
        /// The `OpHitObjectRecordFromQueryEXT` instruction operands.
        hit_object: types.Id,
        ray_query: types.Id,
        sbt_record_index: types.Id,
        hit_object_attributes: types.Id,
        hit_kind: ?types.Id = null,
    },
    /// Payload of the `OpHitObjectRecordMissEXT` instruction.
    hit_object_record_miss_ext: struct {
        /// The `OpHitObjectRecordMissEXT` instruction operands.
        hit_object: types.Id,
        ray_flags: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
    },
    /// Payload of the `OpHitObjectRecordMissMotionEXT` instruction.
    hit_object_record_miss_motion_ext: struct {
        /// The `OpHitObjectRecordMissMotionEXT` instruction operands.
        hit_object: types.Id,
        ray_flags: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        current_time: types.Id,
    },
    /// Payload of the `OpHitObjectGetIntersectionTriangleVertexPositionsEXT` instruction.
    hit_object_get_intersection_triangle_vertex_positions_ext: struct {
        /// The `OpHitObjectGetIntersectionTriangleVertexPositionsEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetRayFlagsEXT` instruction.
    hit_object_get_ray_flags_ext: struct {
        /// The `OpHitObjectGetRayFlagsEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectSetShaderBindingTableRecordIndexEXT` instruction.
    hit_object_set_shader_binding_table_record_index_ext: struct {
        /// The `OpHitObjectSetShaderBindingTableRecordIndexEXT` instruction operands.
        hit_object: types.Id,
        sbt_record_index: types.Id,
    },
    /// Payload of the `OpHitObjectReorderExecuteShaderEXT` instruction.
    hit_object_reorder_execute_shader_ext: struct {
        /// The `OpHitObjectReorderExecuteShaderEXT` instruction operands.
        hit_object: types.Id,
        payload: types.Id,
        hint: ?types.Id = null,
        bits: ?types.Id = null,
    },
    /// Payload of the `OpHitObjectTraceReorderExecuteEXT` instruction.
    hit_object_trace_reorder_execute_ext: struct {
        /// The `OpHitObjectTraceReorderExecuteEXT` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        payload: types.Id,
        hint: ?types.Id = null,
        bits: ?types.Id = null,
    },
    /// Payload of the `OpHitObjectTraceMotionReorderExecuteEXT` instruction.
    hit_object_trace_motion_reorder_execute_ext: struct {
        /// The `OpHitObjectTraceMotionReorderExecuteEXT` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        current_time: types.Id,
        payload: types.Id,
        hint: ?types.Id = null,
        bits: ?types.Id = null,
    },
    /// Payload of the `OpTypeHitObjectEXT` instruction.
    type_hit_object_ext: struct {
        /// The `OpTypeHitObjectEXT` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpReorderThreadWithHintEXT` instruction.
    reorder_thread_with_hint_ext: struct {
        /// The `OpReorderThreadWithHintEXT` instruction operands.
        hint: types.Id,
        bits: types.Id,
    },
    /// Payload of the `OpReorderThreadWithHitObjectEXT` instruction.
    reorder_thread_with_hit_object_ext: struct {
        /// The `OpReorderThreadWithHitObjectEXT` instruction operands.
        hit_object: types.Id,
        hint: ?types.Id = null,
        bits: ?types.Id = null,
    },
    /// Payload of the `OpHitObjectTraceRayEXT` instruction.
    hit_object_trace_ray_ext: struct {
        /// The `OpHitObjectTraceRayEXT` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectTraceRayMotionEXT` instruction.
    hit_object_trace_ray_motion_ext: struct {
        /// The `OpHitObjectTraceRayMotionEXT` instruction operands.
        hit_object: types.Id,
        acceleration_structure: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        current_time: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectRecordEmptyEXT` instruction.
    hit_object_record_empty_ext: struct {
        /// The `OpHitObjectRecordEmptyEXT` instruction operands.
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectExecuteShaderEXT` instruction.
    hit_object_execute_shader_ext: struct {
        /// The `OpHitObjectExecuteShaderEXT` instruction operands.
        hit_object: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpHitObjectGetCurrentTimeEXT` instruction.
    hit_object_get_current_time_ext: struct {
        /// The `OpHitObjectGetCurrentTimeEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetAttributesEXT` instruction.
    hit_object_get_attributes_ext: struct {
        /// The `OpHitObjectGetAttributesEXT` instruction operands.
        hit_object: types.Id,
        hit_object_attribute: types.Id,
    },
    /// Payload of the `OpHitObjectGetHitKindEXT` instruction.
    hit_object_get_hit_kind_ext: struct {
        /// The `OpHitObjectGetHitKindEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetPrimitiveIndexEXT` instruction.
    hit_object_get_primitive_index_ext: struct {
        /// The `OpHitObjectGetPrimitiveIndexEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetGeometryIndexEXT` instruction.
    hit_object_get_geometry_index_ext: struct {
        /// The `OpHitObjectGetGeometryIndexEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetInstanceIdEXT` instruction.
    hit_object_get_instance_id_ext: struct {
        /// The `OpHitObjectGetInstanceIdEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetInstanceCustomIndexEXT` instruction.
    hit_object_get_instance_custom_index_ext: struct {
        /// The `OpHitObjectGetInstanceCustomIndexEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectRayOriginEXT` instruction.
    hit_object_get_object_ray_origin_ext: struct {
        /// The `OpHitObjectGetObjectRayOriginEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectRayDirectionEXT` instruction.
    hit_object_get_object_ray_direction_ext: struct {
        /// The `OpHitObjectGetObjectRayDirectionEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldRayDirectionEXT` instruction.
    hit_object_get_world_ray_direction_ext: struct {
        /// The `OpHitObjectGetWorldRayDirectionEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldRayOriginEXT` instruction.
    hit_object_get_world_ray_origin_ext: struct {
        /// The `OpHitObjectGetWorldRayOriginEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetObjectToWorldEXT` instruction.
    hit_object_get_object_to_world_ext: struct {
        /// The `OpHitObjectGetObjectToWorldEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetWorldToObjectEXT` instruction.
    hit_object_get_world_to_object_ext: struct {
        /// The `OpHitObjectGetWorldToObjectEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetRayTMaxEXT` instruction.
    hit_object_get_ray_t_max_ext: struct {
        /// The `OpHitObjectGetRayTMaxEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpReportIntersectionKHR` instruction.
    report_intersection_khr: struct {
        /// The `OpReportIntersectionKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit: types.Id,
        hit_kind: types.Id,
    },
    /// The `OpIgnoreIntersectionNV` instruction.
    OpIgnoreIntersectionNV,
    /// The `OpTerminateRayNV` instruction.
    OpTerminateRayNV,
    /// Payload of the `OpTraceNV` instruction.
    trace_nv: struct {
        /// The `OpTraceNV` instruction operands.
        accel: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        payload_id: types.Id,
    },
    /// Payload of the `OpTraceMotionNV` instruction.
    trace_motion_nv: struct {
        /// The `OpTraceMotionNV` instruction operands.
        accel: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        time: types.Id,
        payload_id: types.Id,
    },
    /// Payload of the `OpTraceRayMotionNV` instruction.
    trace_ray_motion_nv: struct {
        /// The `OpTraceRayMotionNV` instruction operands.
        accel: types.Id,
        ray_flags: types.Id,
        cull_mask: types.Id,
        sbt_offset: types.Id,
        sbt_stride: types.Id,
        miss_index: types.Id,
        ray_origin: types.Id,
        ray_tmin: types.Id,
        ray_direction: types.Id,
        ray_tmax: types.Id,
        time: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionTriangleVertexPositionsKHR` instruction.
    ray_query_get_intersection_triangle_vertex_positions_khr: struct {
        /// The `OpRayQueryGetIntersectionTriangleVertexPositionsKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpTypeAccelerationStructureKHR` instruction.
    type_acceleration_structure_khr: struct {
        /// The `OpTypeAccelerationStructureKHR` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpExecuteCallableNV` instruction.
    execute_callable_nv: struct {
        /// The `OpExecuteCallableNV` instruction operands.
        sbt_index: types.Id,
        callable_data_id: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionClusterIdNV` instruction.
    ray_query_get_intersection_cluster_id_nv: struct {
        /// The `OpRayQueryGetIntersectionClusterIdNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpHitObjectGetClusterIdNV` instruction.
    hit_object_get_cluster_id_nv: struct {
        /// The `OpHitObjectGetClusterIdNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetRayTMinEXT` instruction.
    hit_object_get_ray_t_min_ext: struct {
        /// The `OpHitObjectGetRayTMinEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetShaderBindingTableRecordIndexEXT` instruction.
    hit_object_get_shader_binding_table_record_index_ext: struct {
        /// The `OpHitObjectGetShaderBindingTableRecordIndexEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetShaderRecordBufferHandleEXT` instruction.
    hit_object_get_shader_record_buffer_handle_ext: struct {
        /// The `OpHitObjectGetShaderRecordBufferHandleEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsEmptyEXT` instruction.
    hit_object_is_empty_ext: struct {
        /// The `OpHitObjectIsEmptyEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsHitEXT` instruction.
    hit_object_is_hit_ext: struct {
        /// The `OpHitObjectIsHitEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsMissEXT` instruction.
    hit_object_is_miss_ext: struct {
        /// The `OpHitObjectIsMissEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpTypeCooperativeMatrixNV` instruction.
    type_cooperative_matrix_nv: struct {
        /// The `OpTypeCooperativeMatrixNV` instruction operands.
        id_result: types.Id,
        component_type: types.Id,
        execution: types.Id,
        rows: types.Id,
        columns: types.Id,
    },
    /// Payload of the `OpCooperativeMatrixLoadNV` instruction.
    cooperative_matrix_load_nv: struct {
        /// The `OpCooperativeMatrixLoadNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        stride: types.Id,
        column_major: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCooperativeMatrixStoreNV` instruction.
    cooperative_matrix_store_nv: struct {
        /// The `OpCooperativeMatrixStoreNV` instruction operands.
        pointer: types.Id,
        object: types.Id,
        stride: types.Id,
        column_major: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpCooperativeMatrixMulAddNV` instruction.
    cooperative_matrix_mul_add_nv: struct {
        /// The `OpCooperativeMatrixMulAddNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        b: types.Id,
        c: types.Id,
    },
    /// Payload of the `OpCooperativeMatrixLengthNV` instruction.
    cooperative_matrix_length_nv: struct {
        /// The `OpCooperativeMatrixLengthNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        type_: types.Id,
    },
    /// Payload of the `OpCooperativeMatrixGetCoordinateEXT` instruction.
    cooperative_matrix_get_coordinate_ext: struct {
        /// The `OpCooperativeMatrixGetCoordinateEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
        index: types.Id,
    },
    /// The `OpBeginInvocationInterlockEXT` instruction.
    OpBeginInvocationInterlockEXT,
    /// The `OpEndInvocationInterlockEXT` instruction.
    OpEndInvocationInterlockEXT,
    /// Payload of the `OpCooperativeMatrixReduceEXT` instruction.
    cooperative_matrix_reduce_ext: struct {
        /// The `OpCooperativeMatrixReduceEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
        reduce: enums.CooperativeMatrixReduce,
        combine_func: types.Id,
    },
    /// Payload of the `OpCooperativeMatrixLoadTensorNV` instruction.
    cooperative_matrix_load_tensor_nv: struct {
        /// The `OpCooperativeMatrixLoadTensorNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        object: types.Id,
        tensor_layout: types.Id,
        memory_operand: enums.MemoryAccess,
        tensor_addressing_operands: enums.TensorAddressingOperands,
    },
    /// Payload of the `OpCooperativeMatrixStoreTensorNV` instruction.
    cooperative_matrix_store_tensor_nv: struct {
        /// The `OpCooperativeMatrixStoreTensorNV` instruction operands.
        pointer: types.Id,
        object: types.Id,
        tensor_layout: types.Id,
        memory_operand: enums.MemoryAccess,
        tensor_addressing_operands: enums.TensorAddressingOperands,
    },
    /// Payload of the `OpCooperativeMatrixPerElementOpEXT` instruction.
    cooperative_matrix_per_element_op_ext: struct {
        /// The `OpCooperativeMatrixPerElementOpEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
        func: types.Id,
        operands: []const types.Id = &.{},
    },
    /// Payload of the `OpTypeTensorLayoutNV` instruction.
    type_tensor_layout_nv: struct {
        /// The `OpTypeTensorLayoutNV` instruction operands.
        id_result: types.Id,
        dim: types.Id,
        clamp_mode: types.Id,
    },
    /// Payload of the `OpTypeTensorViewNV` instruction.
    type_tensor_view_nv: struct {
        /// The `OpTypeTensorViewNV` instruction operands.
        id_result: types.Id,
        dim: types.Id,
        has_dimensions: types.Id,
        p: []const types.Id = &.{},
    },
    /// Payload of the `OpCreateTensorLayoutNV` instruction.
    create_tensor_layout_nv: struct {
        /// The `OpCreateTensorLayoutNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpTensorLayoutSetDimensionNV` instruction.
    tensor_layout_set_dimension_nv: struct {
        /// The `OpTensorLayoutSetDimensionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_layout: types.Id,
        dim: []const types.Id = &.{},
    },
    /// Payload of the `OpTensorLayoutSetStrideNV` instruction.
    tensor_layout_set_stride_nv: struct {
        /// The `OpTensorLayoutSetStrideNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_layout: types.Id,
        stride: []const types.Id = &.{},
    },
    /// Payload of the `OpTensorLayoutSliceNV` instruction.
    tensor_layout_slice_nv: struct {
        /// The `OpTensorLayoutSliceNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_layout: types.Id,
        operands: []const types.Id = &.{},
    },
    /// Payload of the `OpTensorLayoutSetClampValueNV` instruction.
    tensor_layout_set_clamp_value_nv: struct {
        /// The `OpTensorLayoutSetClampValueNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_layout: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpCreateTensorViewNV` instruction.
    create_tensor_view_nv: struct {
        /// The `OpCreateTensorViewNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpTensorViewSetDimensionNV` instruction.
    tensor_view_set_dimension_nv: struct {
        /// The `OpTensorViewSetDimensionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_view: types.Id,
        dim: []const types.Id = &.{},
    },
    /// Payload of the `OpTensorViewSetStrideNV` instruction.
    tensor_view_set_stride_nv: struct {
        /// The `OpTensorViewSetStrideNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_view: types.Id,
        stride: []const types.Id = &.{},
    },
    /// The `OpDemoteToHelperInvocation` instruction.
    OpDemoteToHelperInvocation,
    /// Payload of the `OpIsHelperInvocationEXT` instruction.
    is_helper_invocation_ext: struct {
        /// The `OpIsHelperInvocationEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpTensorViewSetClipNV` instruction.
    tensor_view_set_clip_nv: struct {
        /// The `OpTensorViewSetClipNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_view: types.Id,
        clip_row_offset: types.Id,
        clip_row_span: types.Id,
        clip_col_offset: types.Id,
        clip_col_span: types.Id,
    },
    /// Payload of the `OpTensorLayoutSetBlockSizeNV` instruction.
    tensor_layout_set_block_size_nv: struct {
        /// The `OpTensorLayoutSetBlockSizeNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        tensor_layout: types.Id,
        block_size: []const types.Id = &.{},
    },
    /// Payload of the `OpCooperativeMatrixTransposeNV` instruction.
    cooperative_matrix_transpose_nv: struct {
        /// The `OpCooperativeMatrixTransposeNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        matrix: types.Id,
    },
    /// Payload of the `OpConvertUToImageNV` instruction.
    convert_u_to_image_nv: struct {
        /// The `OpConvertUToImageNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertUToSamplerNV` instruction.
    convert_u_to_sampler_nv: struct {
        /// The `OpConvertUToSamplerNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertImageToUNV` instruction.
    convert_image_to_unv: struct {
        /// The `OpConvertImageToUNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertSamplerToUNV` instruction.
    convert_sampler_to_unv: struct {
        /// The `OpConvertSamplerToUNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertUToSampledImageNV` instruction.
    convert_u_to_sampled_image_nv: struct {
        /// The `OpConvertUToSampledImageNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertSampledImageToUNV` instruction.
    convert_sampled_image_to_unv: struct {
        /// The `OpConvertSampledImageToUNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpSamplerImageAddressingModeNV` instruction.
    sampler_image_addressing_mode_nv: struct {
        /// The `OpSamplerImageAddressingModeNV` instruction operands.
        bit_width: u32,
    },
    /// Payload of the `OpRawAccessChainNV` instruction.
    raw_access_chain_nv: struct {
        /// The `OpRawAccessChainNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        base: types.Id,
        byte_stride: types.Id,
        element_index: types.Id,
        byte_offset: types.Id,
        raw_access_chain_operands: ?enums.RawAccessChainOperands = null,
    },
    /// Payload of the `OpRayQueryGetIntersectionSpherePositionNV` instruction.
    ray_query_get_intersection_sphere_position_nv: struct {
        /// The `OpRayQueryGetIntersectionSpherePositionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionSphereRadiusNV` instruction.
    ray_query_get_intersection_sphere_radius_nv: struct {
        /// The `OpRayQueryGetIntersectionSphereRadiusNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionLSSPositionsNV` instruction.
    ray_query_get_intersection_lss_positions_nv: struct {
        /// The `OpRayQueryGetIntersectionLSSPositionsNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionLSSRadiiNV` instruction.
    ray_query_get_intersection_lss_radii_nv: struct {
        /// The `OpRayQueryGetIntersectionLSSRadiiNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionLSSHitValueNV` instruction.
    ray_query_get_intersection_lss_hit_value_nv: struct {
        /// The `OpRayQueryGetIntersectionLSSHitValueNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpHitObjectGetSpherePositionNV` instruction.
    hit_object_get_sphere_position_nv: struct {
        /// The `OpHitObjectGetSpherePositionNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetSphereRadiusNV` instruction.
    hit_object_get_sphere_radius_nv: struct {
        /// The `OpHitObjectGetSphereRadiusNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetLSSPositionsNV` instruction.
    hit_object_get_lss_positions_nv: struct {
        /// The `OpHitObjectGetLSSPositionsNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectGetLSSRadiiNV` instruction.
    hit_object_get_lss_radii_nv: struct {
        /// The `OpHitObjectGetLSSRadiiNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsSphereHitNV` instruction.
    hit_object_is_sphere_hit_nv: struct {
        /// The `OpHitObjectIsSphereHitNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpHitObjectIsLSSHitNV` instruction.
    hit_object_is_lss_hit_nv: struct {
        /// The `OpHitObjectIsLSSHitNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        hit_object: types.Id,
    },
    /// Payload of the `OpRayQueryIsSphereHitNV` instruction.
    ray_query_is_sphere_hit_nv: struct {
        /// The `OpRayQueryIsSphereHitNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryIsLSSHitNV` instruction.
    ray_query_is_lss_hit_nv: struct {
        /// The `OpRayQueryIsLSSHitNV` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpSubgroupShuffleINTEL` instruction.
    subgroup_shuffle_intel: struct {
        /// The `OpSubgroupShuffleINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        data: types.Id,
        invocation_id: types.Id,
    },
    /// Payload of the `OpSubgroupShuffleDownINTEL` instruction.
    subgroup_shuffle_down_intel: struct {
        /// The `OpSubgroupShuffleDownINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        current: types.Id,
        next: types.Id,
        delta: types.Id,
    },
    /// Payload of the `OpSubgroupShuffleUpINTEL` instruction.
    subgroup_shuffle_up_intel: struct {
        /// The `OpSubgroupShuffleUpINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        previous: types.Id,
        current: types.Id,
        delta: types.Id,
    },
    /// Payload of the `OpSubgroupShuffleXorINTEL` instruction.
    subgroup_shuffle_xor_intel: struct {
        /// The `OpSubgroupShuffleXorINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        data: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpSubgroupBlockReadINTEL` instruction.
    subgroup_block_read_intel: struct {
        /// The `OpSubgroupBlockReadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ptr: types.Id,
    },
    /// Payload of the `OpSubgroupBlockWriteINTEL` instruction.
    subgroup_block_write_intel: struct {
        /// The `OpSubgroupBlockWriteINTEL` instruction operands.
        ptr: types.Id,
        data: types.Id,
    },
    /// Payload of the `OpSubgroupImageBlockReadINTEL` instruction.
    subgroup_image_block_read_intel: struct {
        /// The `OpSubgroupImageBlockReadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
    },
    /// Payload of the `OpSubgroupImageBlockWriteINTEL` instruction.
    subgroup_image_block_write_intel: struct {
        /// The `OpSubgroupImageBlockWriteINTEL` instruction operands.
        image: types.Id,
        coordinate: types.Id,
        data: types.Id,
    },
    /// Payload of the `OpSubgroupImageMediaBlockReadINTEL` instruction.
    subgroup_image_media_block_read_intel: struct {
        /// The `OpSubgroupImageMediaBlockReadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image: types.Id,
        coordinate: types.Id,
        width: types.Id,
        height: types.Id,
    },
    /// Payload of the `OpSubgroupImageMediaBlockWriteINTEL` instruction.
    subgroup_image_media_block_write_intel: struct {
        /// The `OpSubgroupImageMediaBlockWriteINTEL` instruction operands.
        image: types.Id,
        coordinate: types.Id,
        width: types.Id,
        height: types.Id,
        data: types.Id,
    },
    /// Payload of the `OpUCountLeadingZerosINTEL` instruction.
    u_count_leading_zeros_intel: struct {
        /// The `OpUCountLeadingZerosINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpUCountTrailingZerosINTEL` instruction.
    u_count_trailing_zeros_intel: struct {
        /// The `OpUCountTrailingZerosINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpAbsISubINTEL` instruction.
    abs_i_sub_intel: struct {
        /// The `OpAbsISubINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpAbsUSubINTEL` instruction.
    abs_u_sub_intel: struct {
        /// The `OpAbsUSubINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpIAddSatINTEL` instruction.
    i_add_sat_intel: struct {
        /// The `OpIAddSatINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUAddSatINTEL` instruction.
    u_add_sat_intel: struct {
        /// The `OpUAddSatINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpIAverageINTEL` instruction.
    i_average_intel: struct {
        /// The `OpIAverageINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUAverageINTEL` instruction.
    u_average_intel: struct {
        /// The `OpUAverageINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpIAverageRoundedINTEL` instruction.
    i_average_rounded_intel: struct {
        /// The `OpIAverageRoundedINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUAverageRoundedINTEL` instruction.
    u_average_rounded_intel: struct {
        /// The `OpUAverageRoundedINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpISubSatINTEL` instruction.
    i_sub_sat_intel: struct {
        /// The `OpISubSatINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUSubSatINTEL` instruction.
    u_sub_sat_intel: struct {
        /// The `OpUSubSatINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpIMul32x16INTEL` instruction.
    i_mul32x16_intel: struct {
        /// The `OpIMul32x16INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpUMul32x16INTEL` instruction.
    u_mul32x16_intel: struct {
        /// The `OpUMul32x16INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: types.Id,
        operand_2: types.Id,
    },
    /// Payload of the `OpConstantFunctionPointerINTEL` instruction.
    constant_function_pointer_intel: struct {
        /// The `OpConstantFunctionPointerINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        function: types.Id,
    },
    /// Payload of the `OpFunctionPointerCallINTEL` instruction.
    function_pointer_call_intel: struct {
        /// The `OpFunctionPointerCallINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand_1: []const types.Id = &.{},
    },
    /// Payload of the `OpAsmTargetINTEL` instruction.
    asm_target_intel: struct {
        /// The `OpAsmTargetINTEL` instruction operands.
        id_result: types.Id,
        asm_target: []const u8,
    },
    /// Payload of the `OpAsmINTEL` instruction.
    asm_intel: struct {
        /// The `OpAsmINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        asm_type: types.Id,
        target: types.Id,
        asm_instructions: []const u8,
        constraints: []const u8,
    },
    /// Payload of the `OpAsmCallINTEL` instruction.
    asm_call_intel: struct {
        /// The `OpAsmCallINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        asm_: types.Id,
        argument: []const types.Id = &.{},
    },
    /// Payload of the `OpAtomicFMinEXT` instruction.
    atomic_f_min_ext: struct {
        /// The `OpAtomicFMinEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAtomicFMaxEXT` instruction.
    atomic_f_max_ext: struct {
        /// The `OpAtomicFMaxEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpAssumeTrueKHR` instruction.
    assume_true_khr: struct {
        /// The `OpAssumeTrueKHR` instruction operands.
        condition: types.Id,
    },
    /// Payload of the `OpExpectKHR` instruction.
    expect_khr: struct {
        /// The `OpExpectKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
        expected_value: types.Id,
    },
    /// Payload of the `OpDecorateString` instruction.
    decorate_string: struct {
        /// The `OpDecorateString` instruction operands.
        target: types.Id,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpMemberDecorateString` instruction.
    member_decorate_string: struct {
        /// The `OpMemberDecorateString` instruction operands.
        struct_type: types.Id,
        member: u32,
        decoration: enums.Decoration,
    },
    /// Payload of the `OpVmeImageINTEL` instruction.
    vme_image_intel: struct {
        /// The `OpVmeImageINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image_type: types.Id,
        sampler: types.Id,
    },
    /// Payload of the `OpTypeVmeImageINTEL` instruction.
    type_vme_image_intel: struct {
        /// The `OpTypeVmeImageINTEL` instruction operands.
        id_result: types.Id,
        image_type: types.Id,
    },
    /// Payload of the `OpTypeAvcImePayloadINTEL` instruction.
    type_avc_ime_payload_intel: struct {
        /// The `OpTypeAvcImePayloadINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcRefPayloadINTEL` instruction.
    type_avc_ref_payload_intel: struct {
        /// The `OpTypeAvcRefPayloadINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcSicPayloadINTEL` instruction.
    type_avc_sic_payload_intel: struct {
        /// The `OpTypeAvcSicPayloadINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcMcePayloadINTEL` instruction.
    type_avc_mce_payload_intel: struct {
        /// The `OpTypeAvcMcePayloadINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcMceResultINTEL` instruction.
    type_avc_mce_result_intel: struct {
        /// The `OpTypeAvcMceResultINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcImeResultINTEL` instruction.
    type_avc_ime_result_intel: struct {
        /// The `OpTypeAvcImeResultINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcImeResultSingleReferenceStreamoutINTEL` instruction.
    type_avc_ime_result_single_reference_streamout_intel: struct {
        /// The `OpTypeAvcImeResultSingleReferenceStreamoutINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcImeResultDualReferenceStreamoutINTEL` instruction.
    type_avc_ime_result_dual_reference_streamout_intel: struct {
        /// The `OpTypeAvcImeResultDualReferenceStreamoutINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcImeSingleReferenceStreaminINTEL` instruction.
    type_avc_ime_single_reference_streamin_intel: struct {
        /// The `OpTypeAvcImeSingleReferenceStreaminINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcImeDualReferenceStreaminINTEL` instruction.
    type_avc_ime_dual_reference_streamin_intel: struct {
        /// The `OpTypeAvcImeDualReferenceStreaminINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcRefResultINTEL` instruction.
    type_avc_ref_result_intel: struct {
        /// The `OpTypeAvcRefResultINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpTypeAvcSicResultINTEL` instruction.
    type_avc_sic_result_intel: struct {
        /// The `OpTypeAvcSicResultINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultInterBaseMultiReferencePenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_inter_base_multi_reference_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultInterBaseMultiReferencePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetInterBaseMultiReferencePenaltyINTEL` instruction.
    subgroup_avc_mce_set_inter_base_multi_reference_penalty_intel: struct {
        /// The `OpSubgroupAvcMceSetInterBaseMultiReferencePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        reference_base_penalty: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultInterShapePenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_inter_shape_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultInterShapePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetInterShapePenaltyINTEL` instruction.
    subgroup_avc_mce_set_inter_shape_penalty_intel: struct {
        /// The `OpSubgroupAvcMceSetInterShapePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_shape_penalty: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultInterDirectionPenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_inter_direction_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultInterDirectionPenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetInterDirectionPenaltyINTEL` instruction.
    subgroup_avc_mce_set_inter_direction_penalty_intel: struct {
        /// The `OpSubgroupAvcMceSetInterDirectionPenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        direction_cost: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultIntraLumaShapePenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_intra_luma_shape_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultIntraLumaShapePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultInterMotionVectorCostTableINTEL` instruction.
    subgroup_avc_mce_get_default_inter_motion_vector_cost_table_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultInterMotionVectorCostTableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultHighPenaltyCostTableINTEL` instruction.
    subgroup_avc_mce_get_default_high_penalty_cost_table_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultHighPenaltyCostTableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultMediumPenaltyCostTableINTEL` instruction.
    subgroup_avc_mce_get_default_medium_penalty_cost_table_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultMediumPenaltyCostTableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultLowPenaltyCostTableINTEL` instruction.
    subgroup_avc_mce_get_default_low_penalty_cost_table_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultLowPenaltyCostTableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetMotionVectorCostFunctionINTEL` instruction.
    subgroup_avc_mce_set_motion_vector_cost_function_intel: struct {
        /// The `OpSubgroupAvcMceSetMotionVectorCostFunctionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_cost_center_delta: types.Id,
        packed_cost_table: types.Id,
        cost_precision: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultIntraLumaModePenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_intra_luma_mode_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultIntraLumaModePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        slice_type: types.Id,
        qp: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultNonDcLumaIntraPenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_non_dc_luma_intra_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultNonDcLumaIntraPenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetDefaultIntraChromaModeBasePenaltyINTEL` instruction.
    subgroup_avc_mce_get_default_intra_chroma_mode_base_penalty_intel: struct {
        /// The `OpSubgroupAvcMceGetDefaultIntraChromaModeBasePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetAcOnlyHaarINTEL` instruction.
    subgroup_avc_mce_set_ac_only_haar_intel: struct {
        /// The `OpSubgroupAvcMceSetAcOnlyHaarINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetSourceInterlacedFieldPolarityINTEL` instruction.
    subgroup_avc_mce_set_source_interlaced_field_polarity_intel: struct {
        /// The `OpSubgroupAvcMceSetSourceInterlacedFieldPolarityINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        source_field_polarity: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetSingleReferenceInterlacedFieldPolarityINTEL` instruction.
    subgroup_avc_mce_set_single_reference_interlaced_field_polarity_intel: struct {
        /// The `OpSubgroupAvcMceSetSingleReferenceInterlacedFieldPolarityINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        reference_field_polarity: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceSetDualReferenceInterlacedFieldPolaritiesINTEL` instruction.
    subgroup_avc_mce_set_dual_reference_interlaced_field_polarities_intel: struct {
        /// The `OpSubgroupAvcMceSetDualReferenceInterlacedFieldPolaritiesINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        forward_reference_field_polarity: types.Id,
        backward_reference_field_polarity: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToImePayloadINTEL` instruction.
    subgroup_avc_mce_convert_to_ime_payload_intel: struct {
        /// The `OpSubgroupAvcMceConvertToImePayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToImeResultINTEL` instruction.
    subgroup_avc_mce_convert_to_ime_result_intel: struct {
        /// The `OpSubgroupAvcMceConvertToImeResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToRefPayloadINTEL` instruction.
    subgroup_avc_mce_convert_to_ref_payload_intel: struct {
        /// The `OpSubgroupAvcMceConvertToRefPayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToRefResultINTEL` instruction.
    subgroup_avc_mce_convert_to_ref_result_intel: struct {
        /// The `OpSubgroupAvcMceConvertToRefResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToSicPayloadINTEL` instruction.
    subgroup_avc_mce_convert_to_sic_payload_intel: struct {
        /// The `OpSubgroupAvcMceConvertToSicPayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceConvertToSicResultINTEL` instruction.
    subgroup_avc_mce_convert_to_sic_result_intel: struct {
        /// The `OpSubgroupAvcMceConvertToSicResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetMotionVectorsINTEL` instruction.
    subgroup_avc_mce_get_motion_vectors_intel: struct {
        /// The `OpSubgroupAvcMceGetMotionVectorsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterDistortionsINTEL` instruction.
    subgroup_avc_mce_get_inter_distortions_intel: struct {
        /// The `OpSubgroupAvcMceGetInterDistortionsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetBestInterDistortionsINTEL` instruction.
    subgroup_avc_mce_get_best_inter_distortions_intel: struct {
        /// The `OpSubgroupAvcMceGetBestInterDistortionsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterMajorShapeINTEL` instruction.
    subgroup_avc_mce_get_inter_major_shape_intel: struct {
        /// The `OpSubgroupAvcMceGetInterMajorShapeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterMinorShapeINTEL` instruction.
    subgroup_avc_mce_get_inter_minor_shape_intel: struct {
        /// The `OpSubgroupAvcMceGetInterMinorShapeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterDirectionsINTEL` instruction.
    subgroup_avc_mce_get_inter_directions_intel: struct {
        /// The `OpSubgroupAvcMceGetInterDirectionsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterMotionVectorCountINTEL` instruction.
    subgroup_avc_mce_get_inter_motion_vector_count_intel: struct {
        /// The `OpSubgroupAvcMceGetInterMotionVectorCountINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterReferenceIdsINTEL` instruction.
    subgroup_avc_mce_get_inter_reference_ids_intel: struct {
        /// The `OpSubgroupAvcMceGetInterReferenceIdsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcMceGetInterReferenceInterlacedFieldPolaritiesINTEL` instruction.
    subgroup_avc_mce_get_inter_reference_interlaced_field_polarities_intel: struct {
        /// The `OpSubgroupAvcMceGetInterReferenceInterlacedFieldPolaritiesINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_reference_ids: types.Id,
        packed_reference_parameter_field_polarities: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeInitializeINTEL` instruction.
    subgroup_avc_ime_initialize_intel: struct {
        /// The `OpSubgroupAvcImeInitializeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_coord: types.Id,
        partition_mask: types.Id,
        sad_adjustment: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetSingleReferenceINTEL` instruction.
    subgroup_avc_ime_set_single_reference_intel: struct {
        /// The `OpSubgroupAvcImeSetSingleReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ref_offset: types.Id,
        search_window_config: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetDualReferenceINTEL` instruction.
    subgroup_avc_ime_set_dual_reference_intel: struct {
        /// The `OpSubgroupAvcImeSetDualReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        fwd_ref_offset: types.Id,
        bwd_ref_offset: types.Id,
        search_window_config: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeRefWindowSizeINTEL` instruction.
    subgroup_avc_ime_ref_window_size_intel: struct {
        /// The `OpSubgroupAvcImeRefWindowSizeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        search_window_config: types.Id,
        dual_ref: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeAdjustRefOffsetINTEL` instruction.
    subgroup_avc_ime_adjust_ref_offset_intel: struct {
        /// The `OpSubgroupAvcImeAdjustRefOffsetINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ref_offset: types.Id,
        src_coord: types.Id,
        ref_window_size: types.Id,
        image_size: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeConvertToMcePayloadINTEL` instruction.
    subgroup_avc_ime_convert_to_mce_payload_intel: struct {
        /// The `OpSubgroupAvcImeConvertToMcePayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetMaxMotionVectorCountINTEL` instruction.
    subgroup_avc_ime_set_max_motion_vector_count_intel: struct {
        /// The `OpSubgroupAvcImeSetMaxMotionVectorCountINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        max_motion_vector_count: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetUnidirectionalMixDisableINTEL` instruction.
    subgroup_avc_ime_set_unidirectional_mix_disable_intel: struct {
        /// The `OpSubgroupAvcImeSetUnidirectionalMixDisableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetEarlySearchTerminationThresholdINTEL` instruction.
    subgroup_avc_ime_set_early_search_termination_threshold_intel: struct {
        /// The `OpSubgroupAvcImeSetEarlySearchTerminationThresholdINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        threshold: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeSetWeightedSadINTEL` instruction.
    subgroup_avc_ime_set_weighted_sad_intel: struct {
        /// The `OpSubgroupAvcImeSetWeightedSadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_sad_weights: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithSingleReferenceINTEL` instruction.
    subgroup_avc_ime_evaluate_with_single_reference_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithSingleReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithDualReferenceINTEL` instruction.
    subgroup_avc_ime_evaluate_with_dual_reference_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithDualReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminINTEL` instruction.
    subgroup_avc_ime_evaluate_with_single_reference_streamin_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
        streamin_components: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminINTEL` instruction.
    subgroup_avc_ime_evaluate_with_dual_reference_streamin_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
        streamin_components: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreamoutINTEL` instruction.
    subgroup_avc_ime_evaluate_with_single_reference_streamout_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithSingleReferenceStreamoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithDualReferenceStreamoutINTEL` instruction.
    subgroup_avc_ime_evaluate_with_dual_reference_streamout_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithDualReferenceStreamoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminoutINTEL` instruction.
    subgroup_avc_ime_evaluate_with_single_reference_streaminout_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
        streamin_components: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminoutINTEL` instruction.
    subgroup_avc_ime_evaluate_with_dual_reference_streaminout_intel: struct {
        /// The `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
        streamin_components: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeConvertToMceResultINTEL` instruction.
    subgroup_avc_ime_convert_to_mce_result_intel: struct {
        /// The `OpSubgroupAvcImeConvertToMceResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetSingleReferenceStreaminINTEL` instruction.
    subgroup_avc_ime_get_single_reference_streamin_intel: struct {
        /// The `OpSubgroupAvcImeGetSingleReferenceStreaminINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetDualReferenceStreaminINTEL` instruction.
    subgroup_avc_ime_get_dual_reference_streamin_intel: struct {
        /// The `OpSubgroupAvcImeGetDualReferenceStreaminINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeStripSingleReferenceStreamoutINTEL` instruction.
    subgroup_avc_ime_strip_single_reference_streamout_intel: struct {
        /// The `OpSubgroupAvcImeStripSingleReferenceStreamoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeStripDualReferenceStreamoutINTEL` instruction.
    subgroup_avc_ime_strip_dual_reference_streamout_intel: struct {
        /// The `OpSubgroupAvcImeStripDualReferenceStreamoutINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeMotionVectorsINTEL` instruction.
    subgroup_avc_ime_get_streamout_single_reference_major_shape_motion_vectors_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeMotionVectorsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeDistortionsINTEL` instruction.
    subgroup_avc_ime_get_streamout_single_reference_major_shape_distortions_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeDistortionsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeReferenceIdsINTEL` instruction.
    subgroup_avc_ime_get_streamout_single_reference_major_shape_reference_ids_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeReferenceIdsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeMotionVectorsINTEL` instruction.
    subgroup_avc_ime_get_streamout_dual_reference_major_shape_motion_vectors_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeMotionVectorsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
        direction: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeDistortionsINTEL` instruction.
    subgroup_avc_ime_get_streamout_dual_reference_major_shape_distortions_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeDistortionsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
        direction: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeReferenceIdsINTEL` instruction.
    subgroup_avc_ime_get_streamout_dual_reference_major_shape_reference_ids_intel: struct {
        /// The `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeReferenceIdsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
        major_shape: types.Id,
        direction: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetBorderReachedINTEL` instruction.
    subgroup_avc_ime_get_border_reached_intel: struct {
        /// The `OpSubgroupAvcImeGetBorderReachedINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        image_select: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetTruncatedSearchIndicationINTEL` instruction.
    subgroup_avc_ime_get_truncated_search_indication_intel: struct {
        /// The `OpSubgroupAvcImeGetTruncatedSearchIndicationINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetUnidirectionalEarlySearchTerminationINTEL` instruction.
    subgroup_avc_ime_get_unidirectional_early_search_termination_intel: struct {
        /// The `OpSubgroupAvcImeGetUnidirectionalEarlySearchTerminationINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetWeightingPatternMinimumMotionVectorINTEL` instruction.
    subgroup_avc_ime_get_weighting_pattern_minimum_motion_vector_intel: struct {
        /// The `OpSubgroupAvcImeGetWeightingPatternMinimumMotionVectorINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcImeGetWeightingPatternMinimumDistortionINTEL` instruction.
    subgroup_avc_ime_get_weighting_pattern_minimum_distortion_intel: struct {
        /// The `OpSubgroupAvcImeGetWeightingPatternMinimumDistortionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcFmeInitializeINTEL` instruction.
    subgroup_avc_fme_initialize_intel: struct {
        /// The `OpSubgroupAvcFmeInitializeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_coord: types.Id,
        motion_vectors: types.Id,
        major_shapes: types.Id,
        minor_shapes: types.Id,
        direction: types.Id,
        pixel_resolution: types.Id,
        sad_adjustment: types.Id,
    },
    /// Payload of the `OpSubgroupAvcBmeInitializeINTEL` instruction.
    subgroup_avc_bme_initialize_intel: struct {
        /// The `OpSubgroupAvcBmeInitializeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_coord: types.Id,
        motion_vectors: types.Id,
        major_shapes: types.Id,
        minor_shapes: types.Id,
        direction: types.Id,
        pixel_resolution: types.Id,
        bidirectional_weight: types.Id,
        sad_adjustment: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefConvertToMcePayloadINTEL` instruction.
    subgroup_avc_ref_convert_to_mce_payload_intel: struct {
        /// The `OpSubgroupAvcRefConvertToMcePayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefSetBidirectionalMixDisableINTEL` instruction.
    subgroup_avc_ref_set_bidirectional_mix_disable_intel: struct {
        /// The `OpSubgroupAvcRefSetBidirectionalMixDisableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefSetBilinearFilterEnableINTEL` instruction.
    subgroup_avc_ref_set_bilinear_filter_enable_intel: struct {
        /// The `OpSubgroupAvcRefSetBilinearFilterEnableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefEvaluateWithSingleReferenceINTEL` instruction.
    subgroup_avc_ref_evaluate_with_single_reference_intel: struct {
        /// The `OpSubgroupAvcRefEvaluateWithSingleReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefEvaluateWithDualReferenceINTEL` instruction.
    subgroup_avc_ref_evaluate_with_dual_reference_intel: struct {
        /// The `OpSubgroupAvcRefEvaluateWithDualReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefEvaluateWithMultiReferenceINTEL` instruction.
    subgroup_avc_ref_evaluate_with_multi_reference_intel: struct {
        /// The `OpSubgroupAvcRefEvaluateWithMultiReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        packed_reference_ids: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefEvaluateWithMultiReferenceInterlacedINTEL` instruction.
    subgroup_avc_ref_evaluate_with_multi_reference_interlaced_intel: struct {
        /// The `OpSubgroupAvcRefEvaluateWithMultiReferenceInterlacedINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        packed_reference_ids: types.Id,
        packed_reference_field_polarities: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcRefConvertToMceResultINTEL` instruction.
    subgroup_avc_ref_convert_to_mce_result_intel: struct {
        /// The `OpSubgroupAvcRefConvertToMceResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicInitializeINTEL` instruction.
    subgroup_avc_sic_initialize_intel: struct {
        /// The `OpSubgroupAvcSicInitializeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_coord: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicConfigureSkcINTEL` instruction.
    subgroup_avc_sic_configure_skc_intel: struct {
        /// The `OpSubgroupAvcSicConfigureSkcINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        skip_block_partition_type: types.Id,
        skip_motion_vector_mask: types.Id,
        motion_vectors: types.Id,
        bidirectional_weight: types.Id,
        sad_adjustment: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicConfigureIpeLumaINTEL` instruction.
    subgroup_avc_sic_configure_ipe_luma_intel: struct {
        /// The `OpSubgroupAvcSicConfigureIpeLumaINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        luma_intra_partition_mask: types.Id,
        intra_neighbour_availabilty: types.Id,
        left_edge_luma_pixels: types.Id,
        upper_left_corner_luma_pixel: types.Id,
        upper_edge_luma_pixels: types.Id,
        upper_right_edge_luma_pixels: types.Id,
        sad_adjustment: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicConfigureIpeLumaChromaINTEL` instruction.
    subgroup_avc_sic_configure_ipe_luma_chroma_intel: struct {
        /// The `OpSubgroupAvcSicConfigureIpeLumaChromaINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        luma_intra_partition_mask: types.Id,
        intra_neighbour_availabilty: types.Id,
        left_edge_luma_pixels: types.Id,
        upper_left_corner_luma_pixel: types.Id,
        upper_edge_luma_pixels: types.Id,
        upper_right_edge_luma_pixels: types.Id,
        left_edge_chroma_pixels: types.Id,
        upper_left_corner_chroma_pixel: types.Id,
        upper_edge_chroma_pixels: types.Id,
        sad_adjustment: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetMotionVectorMaskINTEL` instruction.
    subgroup_avc_sic_get_motion_vector_mask_intel: struct {
        /// The `OpSubgroupAvcSicGetMotionVectorMaskINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        skip_block_partition_type: types.Id,
        direction: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicConvertToMcePayloadINTEL` instruction.
    subgroup_avc_sic_convert_to_mce_payload_intel: struct {
        /// The `OpSubgroupAvcSicConvertToMcePayloadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetIntraLumaShapePenaltyINTEL` instruction.
    subgroup_avc_sic_set_intra_luma_shape_penalty_intel: struct {
        /// The `OpSubgroupAvcSicSetIntraLumaShapePenaltyINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_shape_penalty: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetIntraLumaModeCostFunctionINTEL` instruction.
    subgroup_avc_sic_set_intra_luma_mode_cost_function_intel: struct {
        /// The `OpSubgroupAvcSicSetIntraLumaModeCostFunctionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        luma_mode_penalty: types.Id,
        luma_packed_neighbor_modes: types.Id,
        luma_packed_non_dc_penalty: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetIntraChromaModeCostFunctionINTEL` instruction.
    subgroup_avc_sic_set_intra_chroma_mode_cost_function_intel: struct {
        /// The `OpSubgroupAvcSicSetIntraChromaModeCostFunctionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        chroma_mode_base_penalty: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetBilinearFilterEnableINTEL` instruction.
    subgroup_avc_sic_set_bilinear_filter_enable_intel: struct {
        /// The `OpSubgroupAvcSicSetBilinearFilterEnableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetSkcForwardTransformEnableINTEL` instruction.
    subgroup_avc_sic_set_skc_forward_transform_enable_intel: struct {
        /// The `OpSubgroupAvcSicSetSkcForwardTransformEnableINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        packed_sad_coefficients: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicSetBlockBasedRawSkipSadINTEL` instruction.
    subgroup_avc_sic_set_block_based_raw_skip_sad_intel: struct {
        /// The `OpSubgroupAvcSicSetBlockBasedRawSkipSadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        block_based_skip_type: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicEvaluateIpeINTEL` instruction.
    subgroup_avc_sic_evaluate_ipe_intel: struct {
        /// The `OpSubgroupAvcSicEvaluateIpeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicEvaluateWithSingleReferenceINTEL` instruction.
    subgroup_avc_sic_evaluate_with_single_reference_intel: struct {
        /// The `OpSubgroupAvcSicEvaluateWithSingleReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicEvaluateWithDualReferenceINTEL` instruction.
    subgroup_avc_sic_evaluate_with_dual_reference_intel: struct {
        /// The `OpSubgroupAvcSicEvaluateWithDualReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        fwd_ref_image: types.Id,
        bwd_ref_image: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicEvaluateWithMultiReferenceINTEL` instruction.
    subgroup_avc_sic_evaluate_with_multi_reference_intel: struct {
        /// The `OpSubgroupAvcSicEvaluateWithMultiReferenceINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        packed_reference_ids: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicEvaluateWithMultiReferenceInterlacedINTEL` instruction.
    subgroup_avc_sic_evaluate_with_multi_reference_interlaced_intel: struct {
        /// The `OpSubgroupAvcSicEvaluateWithMultiReferenceInterlacedINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        src_image: types.Id,
        packed_reference_ids: types.Id,
        packed_reference_field_polarities: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicConvertToMceResultINTEL` instruction.
    subgroup_avc_sic_convert_to_mce_result_intel: struct {
        /// The `OpSubgroupAvcSicConvertToMceResultINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetIpeLumaShapeINTEL` instruction.
    subgroup_avc_sic_get_ipe_luma_shape_intel: struct {
        /// The `OpSubgroupAvcSicGetIpeLumaShapeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetBestIpeLumaDistortionINTEL` instruction.
    subgroup_avc_sic_get_best_ipe_luma_distortion_intel: struct {
        /// The `OpSubgroupAvcSicGetBestIpeLumaDistortionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetBestIpeChromaDistortionINTEL` instruction.
    subgroup_avc_sic_get_best_ipe_chroma_distortion_intel: struct {
        /// The `OpSubgroupAvcSicGetBestIpeChromaDistortionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetPackedIpeLumaModesINTEL` instruction.
    subgroup_avc_sic_get_packed_ipe_luma_modes_intel: struct {
        /// The `OpSubgroupAvcSicGetPackedIpeLumaModesINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetIpeChromaModeINTEL` instruction.
    subgroup_avc_sic_get_ipe_chroma_mode_intel: struct {
        /// The `OpSubgroupAvcSicGetIpeChromaModeINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetPackedSkcLumaCountThresholdINTEL` instruction.
    subgroup_avc_sic_get_packed_skc_luma_count_threshold_intel: struct {
        /// The `OpSubgroupAvcSicGetPackedSkcLumaCountThresholdINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetPackedSkcLumaSumThresholdINTEL` instruction.
    subgroup_avc_sic_get_packed_skc_luma_sum_threshold_intel: struct {
        /// The `OpSubgroupAvcSicGetPackedSkcLumaSumThresholdINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpSubgroupAvcSicGetInterRawSadsINTEL` instruction.
    subgroup_avc_sic_get_inter_raw_sads_intel: struct {
        /// The `OpSubgroupAvcSicGetInterRawSadsINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        payload: types.Id,
    },
    /// Payload of the `OpVariableLengthArrayINTEL` instruction.
    variable_length_array_intel: struct {
        /// The `OpVariableLengthArrayINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        length: types.Id,
    },
    /// Payload of the `OpSaveMemoryINTEL` instruction.
    save_memory_intel: struct {
        /// The `OpSaveMemoryINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
    },
    /// Payload of the `OpRestoreMemoryINTEL` instruction.
    restore_memory_intel: struct {
        /// The `OpRestoreMemoryINTEL` instruction operands.
        ptr: types.Id,
    },
    /// Payload of the `OpArbitraryFloatSinCosPiALTERA` instruction.
    arbitrary_float_sin_cos_pi_altera: struct {
        /// The `OpArbitraryFloatSinCosPiALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        m_result: u32,
        subnormal: u32,
        rounding: u32,
        rounding_accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCastALTERA` instruction.
    arbitrary_float_cast_altera: struct {
        /// The `OpArbitraryFloatCastALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCastFromIntALTERA` instruction.
    arbitrary_float_cast_from_int_altera: struct {
        /// The `OpArbitraryFloatCastFromIntALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        mresult: u32,
        from_sign: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCastToIntALTERA` instruction.
    arbitrary_float_cast_to_int_altera: struct {
        /// The `OpArbitraryFloatCastToIntALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        to_sign: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatAddALTERA` instruction.
    arbitrary_float_add_altera: struct {
        /// The `OpArbitraryFloatAddALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        m_result: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatSubALTERA` instruction.
    arbitrary_float_sub_altera: struct {
        /// The `OpArbitraryFloatSubALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatMulALTERA` instruction.
    arbitrary_float_mul_altera: struct {
        /// The `OpArbitraryFloatMulALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatDivALTERA` instruction.
    arbitrary_float_div_altera: struct {
        /// The `OpArbitraryFloatDivALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatGTALTERA` instruction.
    arbitrary_float_gtaltera: struct {
        /// The `OpArbitraryFloatGTALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
    },
    /// Payload of the `OpArbitraryFloatGEALTERA` instruction.
    arbitrary_float_gealtera: struct {
        /// The `OpArbitraryFloatGEALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
    },
    /// Payload of the `OpArbitraryFloatLTALTERA` instruction.
    arbitrary_float_ltaltera: struct {
        /// The `OpArbitraryFloatLTALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
    },
    /// Payload of the `OpArbitraryFloatLEALTERA` instruction.
    arbitrary_float_lealtera: struct {
        /// The `OpArbitraryFloatLEALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
    },
    /// Payload of the `OpArbitraryFloatEQALTERA` instruction.
    arbitrary_float_eqaltera: struct {
        /// The `OpArbitraryFloatEQALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
    },
    /// Payload of the `OpArbitraryFloatRecipALTERA` instruction.
    arbitrary_float_recip_altera: struct {
        /// The `OpArbitraryFloatRecipALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatRSqrtALTERA` instruction.
    arbitrary_float_r_sqrt_altera: struct {
        /// The `OpArbitraryFloatRSqrtALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCbrtALTERA` instruction.
    arbitrary_float_cbrt_altera: struct {
        /// The `OpArbitraryFloatCbrtALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatHypotALTERA` instruction.
    arbitrary_float_hypot_altera: struct {
        /// The `OpArbitraryFloatHypotALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatSqrtALTERA` instruction.
    arbitrary_float_sqrt_altera: struct {
        /// The `OpArbitraryFloatSqrtALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatLogINTEL` instruction.
    arbitrary_float_log_intel: struct {
        /// The `OpArbitraryFloatLogINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatLog2INTEL` instruction.
    arbitrary_float_log2_intel: struct {
        /// The `OpArbitraryFloatLog2INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatLog10INTEL` instruction.
    arbitrary_float_log10_intel: struct {
        /// The `OpArbitraryFloatLog10INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatLog1pINTEL` instruction.
    arbitrary_float_log1p_intel: struct {
        /// The `OpArbitraryFloatLog1pINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatExpINTEL` instruction.
    arbitrary_float_exp_intel: struct {
        /// The `OpArbitraryFloatExpINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatExp2INTEL` instruction.
    arbitrary_float_exp2_intel: struct {
        /// The `OpArbitraryFloatExp2INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatExp10INTEL` instruction.
    arbitrary_float_exp10_intel: struct {
        /// The `OpArbitraryFloatExp10INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatExpm1INTEL` instruction.
    arbitrary_float_expm1_intel: struct {
        /// The `OpArbitraryFloatExpm1INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatSinINTEL` instruction.
    arbitrary_float_sin_intel: struct {
        /// The `OpArbitraryFloatSinINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCosINTEL` instruction.
    arbitrary_float_cos_intel: struct {
        /// The `OpArbitraryFloatCosINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatSinCosINTEL` instruction.
    arbitrary_float_sin_cos_intel: struct {
        /// The `OpArbitraryFloatSinCosINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatSinPiINTEL` instruction.
    arbitrary_float_sin_pi_intel: struct {
        /// The `OpArbitraryFloatSinPiINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatCosPiINTEL` instruction.
    arbitrary_float_cos_pi_intel: struct {
        /// The `OpArbitraryFloatCosPiINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatASinINTEL` instruction.
    arbitrary_float_a_sin_intel: struct {
        /// The `OpArbitraryFloatASinINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatASinPiINTEL` instruction.
    arbitrary_float_a_sin_pi_intel: struct {
        /// The `OpArbitraryFloatASinPiINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatACosINTEL` instruction.
    arbitrary_float_a_cos_intel: struct {
        /// The `OpArbitraryFloatACosINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        m1: u32,
        mout: u32,
        enable_subnormals: u32,
        rounding_mode: u32,
        rounding_accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatACosPiINTEL` instruction.
    arbitrary_float_a_cos_pi_intel: struct {
        /// The `OpArbitraryFloatACosPiINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatATanINTEL` instruction.
    arbitrary_float_a_tan_intel: struct {
        /// The `OpArbitraryFloatATanINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatATanPiINTEL` instruction.
    arbitrary_float_a_tan_pi_intel: struct {
        /// The `OpArbitraryFloatATanPiINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatATan2INTEL` instruction.
    arbitrary_float_a_tan2_intel: struct {
        /// The `OpArbitraryFloatATan2INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatPowINTEL` instruction.
    arbitrary_float_pow_intel: struct {
        /// The `OpArbitraryFloatPowINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatPowRINTEL` instruction.
    arbitrary_float_pow_rintel: struct {
        /// The `OpArbitraryFloatPowRINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        mb: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpArbitraryFloatPowNINTEL` instruction.
    arbitrary_float_pow_nintel: struct {
        /// The `OpArbitraryFloatPowNINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        ma: u32,
        b: types.Id,
        sign_of_b: u32,
        mresult: u32,
        subnormal: u32,
        rounding: u32,
        accuracy: u32,
    },
    /// Payload of the `OpLoopControlINTEL` instruction.
    loop_control_intel: struct {
        /// The `OpLoopControlINTEL` instruction operands.
        loop_control_parameters: []const u32 = &.{},
    },
    /// Payload of the `OpAliasDomainDeclINTEL` instruction.
    alias_domain_decl_intel: struct {
        /// The `OpAliasDomainDeclINTEL` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpAliasScopeDeclINTEL` instruction.
    alias_scope_decl_intel: struct {
        /// The `OpAliasScopeDeclINTEL` instruction operands.
        id_result: types.Id,
        alias_domain: types.Id,
    },
    /// Payload of the `OpAliasScopeListDeclINTEL` instruction.
    alias_scope_list_decl_intel: struct {
        /// The `OpAliasScopeListDeclINTEL` instruction operands.
        id_result: types.Id,
        alias_scope_1_alias_scope_2: []const types.Id = &.{},
    },
    /// Payload of the `OpFixedSqrtALTERA` instruction.
    fixed_sqrt_altera: struct {
        /// The `OpFixedSqrtALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedRecipALTERA` instruction.
    fixed_recip_altera: struct {
        /// The `OpFixedRecipALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedRsqrtALTERA` instruction.
    fixed_rsqrt_altera: struct {
        /// The `OpFixedRsqrtALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedSinALTERA` instruction.
    fixed_sin_altera: struct {
        /// The `OpFixedSinALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedCosALTERA` instruction.
    fixed_cos_altera: struct {
        /// The `OpFixedCosALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedSinCosALTERA` instruction.
    fixed_sin_cos_altera: struct {
        /// The `OpFixedSinCosALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedSinPiALTERA` instruction.
    fixed_sin_pi_altera: struct {
        /// The `OpFixedSinPiALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedCosPiALTERA` instruction.
    fixed_cos_pi_altera: struct {
        /// The `OpFixedCosPiALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedSinCosPiALTERA` instruction.
    fixed_sin_cos_pi_altera: struct {
        /// The `OpFixedSinCosPiALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedLogALTERA` instruction.
    fixed_log_altera: struct {
        /// The `OpFixedLogALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpFixedExpALTERA` instruction.
    fixed_exp_altera: struct {
        /// The `OpFixedExpALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
        s: u32,
        i: u32,
        r_i: u32,
        q: u32,
        o: u32,
    },
    /// Payload of the `OpPtrCastToCrossWorkgroupALTERA` instruction.
    ptr_cast_to_cross_workgroup_altera: struct {
        /// The `OpPtrCastToCrossWorkgroupALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpCrossWorkgroupCastToPtrALTERA` instruction.
    cross_workgroup_cast_to_ptr_altera: struct {
        /// The `OpCrossWorkgroupCastToPtrALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
    },
    /// Payload of the `OpReadPipeBlockingALTERA` instruction.
    read_pipe_blocking_altera: struct {
        /// The `OpReadPipeBlockingALTERA` instruction operands.
        pipe: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpWritePipeBlockingALTERA` instruction.
    write_pipe_blocking_altera: struct {
        /// The `OpWritePipeBlockingALTERA` instruction operands.
        pipe: types.Id,
        pointer: types.Id,
        packet_size: types.Id,
        packet_alignment: types.Id,
    },
    /// Payload of the `OpFPGARegALTERA` instruction.
    fpga_reg_altera: struct {
        /// The `OpFPGARegALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        input: types.Id,
    },
    /// Payload of the `OpRayQueryGetRayTMinKHR` instruction.
    ray_query_get_ray_t_min_khr: struct {
        /// The `OpRayQueryGetRayTMinKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetRayFlagsKHR` instruction.
    ray_query_get_ray_flags_khr: struct {
        /// The `OpRayQueryGetRayFlagsKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionTKHR` instruction.
    ray_query_get_intersection_tkhr: struct {
        /// The `OpRayQueryGetIntersectionTKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceCustomIndexKHR` instruction.
    ray_query_get_intersection_instance_custom_index_khr: struct {
        /// The `OpRayQueryGetIntersectionInstanceCustomIndexKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceIdKHR` instruction.
    ray_query_get_intersection_instance_id_khr: struct {
        /// The `OpRayQueryGetIntersectionInstanceIdKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionInstanceShaderBindingTableRecordOffsetKHR` instruction.
    ray_query_get_intersection_instance_shader_binding_table_record_offset_khr: struct {
        /// The `OpRayQueryGetIntersectionInstanceShaderBindingTableRecordOffsetKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionGeometryIndexKHR` instruction.
    ray_query_get_intersection_geometry_index_khr: struct {
        /// The `OpRayQueryGetIntersectionGeometryIndexKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionPrimitiveIndexKHR` instruction.
    ray_query_get_intersection_primitive_index_khr: struct {
        /// The `OpRayQueryGetIntersectionPrimitiveIndexKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionBarycentricsKHR` instruction.
    ray_query_get_intersection_barycentrics_khr: struct {
        /// The `OpRayQueryGetIntersectionBarycentricsKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionFrontFaceKHR` instruction.
    ray_query_get_intersection_front_face_khr: struct {
        /// The `OpRayQueryGetIntersectionFrontFaceKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionCandidateAABBOpaqueKHR` instruction.
    ray_query_get_intersection_candidate_aabb_opaque_khr: struct {
        /// The `OpRayQueryGetIntersectionCandidateAABBOpaqueKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionObjectRayDirectionKHR` instruction.
    ray_query_get_intersection_object_ray_direction_khr: struct {
        /// The `OpRayQueryGetIntersectionObjectRayDirectionKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionObjectRayOriginKHR` instruction.
    ray_query_get_intersection_object_ray_origin_khr: struct {
        /// The `OpRayQueryGetIntersectionObjectRayOriginKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetWorldRayDirectionKHR` instruction.
    ray_query_get_world_ray_direction_khr: struct {
        /// The `OpRayQueryGetWorldRayDirectionKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetWorldRayOriginKHR` instruction.
    ray_query_get_world_ray_origin_khr: struct {
        /// The `OpRayQueryGetWorldRayOriginKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionObjectToWorldKHR` instruction.
    ray_query_get_intersection_object_to_world_khr: struct {
        /// The `OpRayQueryGetIntersectionObjectToWorldKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpRayQueryGetIntersectionWorldToObjectKHR` instruction.
    ray_query_get_intersection_world_to_object_khr: struct {
        /// The `OpRayQueryGetIntersectionWorldToObjectKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ray_query: types.Id,
        intersection: types.Id,
    },
    /// Payload of the `OpAtomicFAddEXT` instruction.
    atomic_f_add_ext: struct {
        /// The `OpAtomicFAddEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        memory: types.Id,
        semantics: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpTypeBufferSurfaceINTEL` instruction.
    type_buffer_surface_intel: struct {
        /// The `OpTypeBufferSurfaceINTEL` instruction operands.
        id_result: types.Id,
        access_qualifier: enums.AccessQualifier,
    },
    /// Payload of the `OpTypeStructContinuedINTEL` instruction.
    type_struct_continued_intel: struct {
        /// The `OpTypeStructContinuedINTEL` instruction operands.
        member_0_type_member_1_type: []const types.Id = &.{},
    },
    /// Payload of the `OpConstantCompositeContinuedINTEL` instruction.
    constant_composite_continued_intel: struct {
        /// The `OpConstantCompositeContinuedINTEL` instruction operands.
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpSpecConstantCompositeContinuedINTEL` instruction.
    spec_constant_composite_continued_intel: struct {
        /// The `OpSpecConstantCompositeContinuedINTEL` instruction operands.
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpCompositeConstructContinuedINTEL` instruction.
    composite_construct_continued_intel: struct {
        /// The `OpCompositeConstructContinuedINTEL` instruction operands.
        constituents: []const types.Id = &.{},
    },
    /// Payload of the `OpConvertFToBF16INTEL` instruction.
    convert_f_to_bf16_intel: struct {
        /// The `OpConvertFToBF16INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        float_value: types.Id,
    },
    /// Payload of the `OpConvertBF16ToFINTEL` instruction.
    convert_bf16_to_fintel: struct {
        /// The `OpConvertBF16ToFINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        b_float16_value: types.Id,
    },
    /// Payload of the `OpControlBarrierArriveEXT` instruction.
    control_barrier_arrive_ext: struct {
        /// The `OpControlBarrierArriveEXT` instruction operands.
        execution: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpControlBarrierWaitEXT` instruction.
    control_barrier_wait_ext: struct {
        /// The `OpControlBarrierWaitEXT` instruction operands.
        execution: types.Id,
        memory: types.Id,
        semantics: types.Id,
    },
    /// Payload of the `OpArithmeticFenceEXT` instruction.
    arithmetic_fence_ext: struct {
        /// The `OpArithmeticFenceEXT` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target: types.Id,
    },
    /// Payload of the `OpTaskSequenceCreateALTERA` instruction.
    task_sequence_create_altera: struct {
        /// The `OpTaskSequenceCreateALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        function: types.Id,
        pipelined: u32,
        use_stall_enable_clusters: u32,
        get_capacity: u32,
        async_capacity: u32,
    },
    /// Payload of the `OpTaskSequenceAsyncALTERA` instruction.
    task_sequence_async_altera: struct {
        /// The `OpTaskSequenceAsyncALTERA` instruction operands.
        sequence: types.Id,
        arguments: []const types.Id = &.{},
    },
    /// Payload of the `OpTaskSequenceGetALTERA` instruction.
    task_sequence_get_altera: struct {
        /// The `OpTaskSequenceGetALTERA` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        sequence: types.Id,
    },
    /// Payload of the `OpTaskSequenceReleaseALTERA` instruction.
    task_sequence_release_altera: struct {
        /// The `OpTaskSequenceReleaseALTERA` instruction operands.
        sequence: types.Id,
    },
    /// Payload of the `OpTypeTaskSequenceALTERA` instruction.
    type_task_sequence_altera: struct {
        /// The `OpTypeTaskSequenceALTERA` instruction operands.
        id_result: types.Id,
    },
    /// Payload of the `OpSubgroupBitcastShuffleINTEL` instruction.
    subgroup_bitcast_shuffle_intel: struct {
        /// The `OpSubgroupBitcastShuffleINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpStochasticRoundFToFINTEL` instruction.
    stochastic_round_f_to_fintel: struct {
        /// The `OpStochasticRoundFToFINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
        seed: types.Id,
        next_seed: ?types.Id = null,
    },
    /// Payload of the `OpClampStochasticRoundFToSINTEL` instruction.
    clamp_stochastic_round_f_to_sintel: struct {
        /// The `OpClampStochasticRoundFToSINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
        seed: types.Id,
        next_seed: ?types.Id = null,
    },
    /// Payload of the `OpSubgroupBlockPrefetchINTEL` instruction.
    subgroup_block_prefetch_intel: struct {
        /// The `OpSubgroupBlockPrefetchINTEL` instruction operands.
        ptr: types.Id,
        num_bytes: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpSubgroup2DBlockLoadINTEL` instruction.
    subgroup2_d_block_load_intel: struct {
        /// The `OpSubgroup2DBlockLoadINTEL` instruction operands.
        element_size: types.Id,
        block_width: types.Id,
        block_height: types.Id,
        block_count: types.Id,
        src_base_pointer: types.Id,
        memory_width: types.Id,
        memory_height: types.Id,
        memory_pitch: types.Id,
        coordinate: types.Id,
        dst_pointer: types.Id,
    },
    /// Payload of the `OpSubgroup2DBlockLoadTransformINTEL` instruction.
    subgroup2_d_block_load_transform_intel: struct {
        /// The `OpSubgroup2DBlockLoadTransformINTEL` instruction operands.
        element_size: types.Id,
        block_width: types.Id,
        block_height: types.Id,
        block_count: types.Id,
        src_base_pointer: types.Id,
        memory_width: types.Id,
        memory_height: types.Id,
        memory_pitch: types.Id,
        coordinate: types.Id,
        dst_pointer: types.Id,
    },
    /// Payload of the `OpSubgroup2DBlockLoadTransposeINTEL` instruction.
    subgroup2_d_block_load_transpose_intel: struct {
        /// The `OpSubgroup2DBlockLoadTransposeINTEL` instruction operands.
        element_size: types.Id,
        block_width: types.Id,
        block_height: types.Id,
        block_count: types.Id,
        src_base_pointer: types.Id,
        memory_width: types.Id,
        memory_height: types.Id,
        memory_pitch: types.Id,
        coordinate: types.Id,
        dst_pointer: types.Id,
    },
    /// Payload of the `OpSubgroup2DBlockPrefetchINTEL` instruction.
    subgroup2_d_block_prefetch_intel: struct {
        /// The `OpSubgroup2DBlockPrefetchINTEL` instruction operands.
        element_size: types.Id,
        block_width: types.Id,
        block_height: types.Id,
        block_count: types.Id,
        src_base_pointer: types.Id,
        memory_width: types.Id,
        memory_height: types.Id,
        memory_pitch: types.Id,
        coordinate: types.Id,
    },
    /// Payload of the `OpSubgroup2DBlockStoreINTEL` instruction.
    subgroup2_d_block_store_intel: struct {
        /// The `OpSubgroup2DBlockStoreINTEL` instruction operands.
        element_size: types.Id,
        block_width: types.Id,
        block_height: types.Id,
        block_count: types.Id,
        src_pointer: types.Id,
        dst_base_pointer: types.Id,
        memory_width: types.Id,
        memory_height: types.Id,
        memory_pitch: types.Id,
        coordinate: types.Id,
    },
    /// Payload of the `OpSubgroupMatrixMultiplyAccumulateINTEL` instruction.
    subgroup_matrix_multiply_accumulate_intel: struct {
        /// The `OpSubgroupMatrixMultiplyAccumulateINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        k_dim: types.Id,
        matrix_a: types.Id,
        matrix_b: types.Id,
        matrix_c: types.Id,
        matrix_multiply_accumulate_operands: ?enums.MatrixMultiplyAccumulateOperands = null,
    },
    /// Payload of the `OpBitwiseFunctionINTEL` instruction.
    bitwise_function_intel: struct {
        /// The `OpBitwiseFunctionINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        a: types.Id,
        b: types.Id,
        c: types.Id,
        lut_index: types.Id,
    },
    /// Payload of the `OpUntypedVariableLengthArrayINTEL` instruction.
    untyped_variable_length_array_intel: struct {
        /// The `OpUntypedVariableLengthArrayINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        element_type: types.Id,
        length: types.Id,
    },
    /// Payload of the `OpConditionalExtensionINTEL` instruction.
    conditional_extension_intel: struct {
        /// The `OpConditionalExtensionINTEL` instruction operands.
        condition: types.Id,
        name: []const u8,
    },
    /// Payload of the `OpConditionalEntryPointINTEL` instruction.
    conditional_entry_point_intel: struct {
        /// The `OpConditionalEntryPointINTEL` instruction operands.
        condition: types.Id,
        execution_model: enums.ExecutionModel,
        entry_point: types.Id,
        name: []const u8,
        interface: []const types.Id = &.{},
    },
    /// Payload of the `OpConditionalCapabilityINTEL` instruction.
    conditional_capability_intel: struct {
        /// The `OpConditionalCapabilityINTEL` instruction operands.
        condition: types.Id,
        capability: enums.Capability,
    },
    /// Payload of the `OpSpecConstantTargetINTEL` instruction.
    spec_constant_target_intel: struct {
        /// The `OpSpecConstantTargetINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        target: u32,
        features: []const u32 = &.{},
    },
    /// Payload of the `OpSpecConstantArchitectureINTEL` instruction.
    spec_constant_architecture_intel: struct {
        /// The `OpSpecConstantArchitectureINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        category: u32,
        family: u32,
        opcode: u32,
        architecture: u32,
    },
    /// Payload of the `OpSpecConstantCapabilitiesINTEL` instruction.
    spec_constant_capabilities_intel: struct {
        /// The `OpSpecConstantCapabilitiesINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        capabilities: []const enums.Capability = &.{},
    },
    /// Payload of the `OpConditionalCopyObjectINTEL` instruction.
    conditional_copy_object_intel: struct {
        /// The `OpConditionalCopyObjectINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        condition_0_operand_0_condition_1_operand_1: []const types.Id = &.{},
    },
    /// Payload of the `OpPredicatedLoadINTEL` instruction.
    predicated_load_intel: struct {
        /// The `OpPredicatedLoadINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        pointer: types.Id,
        predicate: types.Id,
        default_value: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpPredicatedStoreINTEL` instruction.
    predicated_store_intel: struct {
        /// The `OpPredicatedStoreINTEL` instruction operands.
        pointer: types.Id,
        object: types.Id,
        predicate: types.Id,
        memory_access: ?enums.MemoryAccess = null,
    },
    /// Payload of the `OpPauseINTEL` instruction.
    pause_intel: struct {
        /// The `OpPauseINTEL` instruction operands.
        clocks: types.Id,
    },
    /// Payload of the `OpGroupIMulKHR` instruction.
    group_i_mul_khr: struct {
        /// The `OpGroupIMulKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupFMulKHR` instruction.
    group_f_mul_khr: struct {
        /// The `OpGroupFMulKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupBitwiseAndKHR` instruction.
    group_bitwise_and_khr: struct {
        /// The `OpGroupBitwiseAndKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupBitwiseOrKHR` instruction.
    group_bitwise_or_khr: struct {
        /// The `OpGroupBitwiseOrKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupBitwiseXorKHR` instruction.
    group_bitwise_xor_khr: struct {
        /// The `OpGroupBitwiseXorKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupLogicalAndKHR` instruction.
    group_logical_and_khr: struct {
        /// The `OpGroupLogicalAndKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupLogicalOrKHR` instruction.
    group_logical_or_khr: struct {
        /// The `OpGroupLogicalOrKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpGroupLogicalXorKHR` instruction.
    group_logical_xor_khr: struct {
        /// The `OpGroupLogicalXorKHR` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        execution: types.Id,
        operation: enums.GroupOperation,
        x: types.Id,
    },
    /// Payload of the `OpClampConvertFToSINTEL` instruction.
    clamp_convert_f_to_sintel: struct {
        /// The `OpClampConvertFToSINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        value: types.Id,
    },
    /// Payload of the `OpRoundFToTF32INTEL` instruction.
    round_f_to_tf32_intel: struct {
        /// The `OpRoundFToTF32INTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        float_value: types.Id,
    },
    /// Payload of the `OpMaskedGatherINTEL` instruction.
    masked_gather_intel: struct {
        /// The `OpMaskedGatherINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        ptr_vector: types.Id,
        alignment: u32,
        mask: types.Id,
        fill_empty: types.Id,
    },
    /// Payload of the `OpMaskedScatterINTEL` instruction.
    masked_scatter_intel: struct {
        /// The `OpMaskedScatterINTEL` instruction operands.
        input_vector: types.Id,
        ptr_vector: types.Id,
        alignment: u32,
        mask: types.Id,
    },
    /// Payload of the `OpConvertHandleToImageINTEL` instruction.
    convert_handle_to_image_intel: struct {
        /// The `OpConvertHandleToImageINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertHandleToSamplerINTEL` instruction.
    convert_handle_to_sampler_intel: struct {
        /// The `OpConvertHandleToSamplerINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpConvertHandleToSampledImageINTEL` instruction.
    convert_handle_to_sampled_image_intel: struct {
        /// The `OpConvertHandleToSampledImageINTEL` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        operand: types.Id,
    },
    /// Payload of the `OpFDot2MixAcc32VALVE` instruction.
    f_dot2_mix_acc32_valve: struct {
        /// The `OpFDot2MixAcc32VALVE` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
    },
    /// Payload of the `OpFDot2MixAcc16VALVE` instruction.
    f_dot2_mix_acc16_valve: struct {
        /// The `OpFDot2MixAcc16VALVE` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
    },
    /// Payload of the `OpFDot4MixAcc32VALVE` instruction.
    f_dot4_mix_acc32_valve: struct {
        /// The `OpFDot4MixAcc32VALVE` instruction operands.
        id_result_type: types.Id,
        id_result: types.Id,
        vector_1: types.Id,
        vector_2: types.Id,
        accumulator: types.Id,
    },

    /// Constructs the `OpUndef` instruction with the required operands.
    pub inline fn OpUndef(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .undef = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSourceContinued` instruction with the required operands.
    pub inline fn OpSourceContinued(continued_source: []const u8) Instruction {
        return .{ .source_continued = .{
            .continued_source = continued_source,
        } };
    }

    /// Constructs the `OpSource` instruction with the required operands.
    pub inline fn OpSource(source_language: enums.SourceLanguage, version: u32) Instruction {
        return .{ .source = .{
            .source_language = source_language,
            .version = version,
        } };
    }

    /// Constructs the `OpSource` instruction with all operands.
    pub inline fn OpSourceFull(source_language: enums.SourceLanguage, version: u32, file: anytype, source: ?[]const u8) Instruction {
        return .{ .source = .{
            .source_language = source_language,
            .version = version,
            .file = builders.optId(file),
            .source = source,
        } };
    }

    /// Constructs the `OpSourceExtension` instruction with the required operands.
    pub inline fn OpSourceExtension(extension: []const u8) Instruction {
        return .{ .source_extension = .{
            .extension = extension,
        } };
    }

    /// Constructs the `OpName` instruction with the required operands.
    pub inline fn OpName(target: anytype, name: []const u8) Instruction {
        return .{ .name = .{
            .target = builders.id(target),
            .name = name,
        } };
    }

    /// Constructs the `OpMemberName` instruction with the required operands.
    pub inline fn OpMemberName(type_: anytype, member: u32, name: []const u8) Instruction {
        return .{ .member_name = .{
            .type_ = builders.id(type_),
            .member = member,
            .name = name,
        } };
    }

    /// Constructs the `OpString` instruction with the required operands.
    pub inline fn OpString(id_result: anytype, string: []const u8) Instruction {
        return .{ .string = .{
            .id_result = builders.id(id_result),
            .string = string,
        } };
    }

    /// Constructs the `OpLine` instruction with the required operands.
    pub inline fn OpLine(file: anytype, line: u32, column: u32) Instruction {
        return .{ .line = .{
            .file = builders.id(file),
            .line = line,
            .column = column,
        } };
    }

    /// Constructs the `OpExtension` instruction with the required operands.
    pub inline fn OpExtension(name: []const u8) Instruction {
        return .{ .extension = .{
            .name = name,
        } };
    }

    /// Constructs the `OpExtInstImport` instruction with the required operands.
    pub inline fn OpExtInstImport(id_result: anytype, name: []const u8) Instruction {
        return .{ .ext_inst_import = .{
            .id_result = builders.id(id_result),
            .name = name,
        } };
    }

    /// Constructs the `OpExtInst` instruction with the required operands.
    pub inline fn OpExtInst(id_result: anytype, id_result_type: anytype, set: anytype, instruction: u32) Instruction {
        return .{ .ext_inst = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .set = builders.id(set),
            .instruction = instruction,
        } };
    }

    /// Constructs the `OpExtInst` instruction with all operands.
    pub inline fn OpExtInstFull(id_result: anytype, id_result_type: anytype, set: anytype, instruction: u32, operand_1_operand_2: anytype) Instruction {
        return .{ .ext_inst = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .set = builders.id(set),
            .instruction = instruction,
            .operand_1_operand_2 = builders.idSlice(operand_1_operand_2),
        } };
    }

    /// Constructs the `OpMemoryModel` instruction with the required operands.
    pub inline fn OpMemoryModel(addressing_model: enums.AddressingModel, memory_model: enums.MemoryModel) Instruction {
        return .{ .memory_model = .{
            .addressing_model = addressing_model,
            .memory_model = memory_model,
        } };
    }

    /// Constructs the `OpEntryPoint` instruction with the required operands.
    pub inline fn OpEntryPoint(execution_model: enums.ExecutionModel, entry_point: anytype, name: []const u8) Instruction {
        return .{ .entry_point = .{
            .execution_model = execution_model,
            .entry_point = builders.id(entry_point),
            .name = name,
        } };
    }

    /// Constructs the `OpEntryPoint` instruction with all operands.
    pub inline fn OpEntryPointFull(execution_model: enums.ExecutionModel, entry_point: anytype, name: []const u8, interface: anytype) Instruction {
        return .{ .entry_point = .{
            .execution_model = execution_model,
            .entry_point = builders.id(entry_point),
            .name = name,
            .interface = builders.idSlice(interface),
        } };
    }

    /// Constructs the `OpExecutionMode` instruction with the required operands.
    pub inline fn OpExecutionMode(entry_point: anytype, mode: anytype) Instruction {
        return .{ .execution_mode = .{
            .entry_point = builders.id(entry_point),
            .mode = enums.ExecutionMode.fromAny(mode),
        } };
    }

    /// Constructs the `OpCapability` instruction with the required operands.
    pub inline fn OpCapability(capability: enums.Capability) Instruction {
        return .{ .capability = .{
            .capability = capability,
        } };
    }

    /// Constructs the `OpTypeVoid` instruction with the required operands.
    pub inline fn OpTypeVoid(id_result: anytype) Instruction {
        return .{ .type_void = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeBool` instruction with the required operands.
    pub inline fn OpTypeBool(id_result: anytype) Instruction {
        return .{ .type_bool = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeInt` instruction with the required operands.
    pub inline fn OpTypeInt(id_result: anytype, width: u32, signedness: u32) Instruction {
        return .{ .type_int = .{
            .id_result = builders.id(id_result),
            .width = width,
            .signedness = signedness,
        } };
    }

    /// Constructs the `OpTypeFloat` instruction with the required operands.
    pub inline fn OpTypeFloat(id_result: anytype, width: u32) Instruction {
        return .{ .type_float = .{
            .id_result = builders.id(id_result),
            .width = width,
        } };
    }

    /// Constructs the `OpTypeFloat` instruction with all operands.
    pub inline fn OpTypeFloatFull(id_result: anytype, width: u32, floating_point_encoding: ?enums.FPEncoding) Instruction {
        return .{ .type_float = .{
            .id_result = builders.id(id_result),
            .width = width,
            .floating_point_encoding = floating_point_encoding,
        } };
    }

    /// Constructs the `OpTypeVector` instruction with the required operands.
    pub inline fn OpTypeVector(id_result: anytype, component_type: anytype, component_count: u32) Instruction {
        return .{ .type_vector = .{
            .id_result = builders.id(id_result),
            .component_type = builders.id(component_type),
            .component_count = component_count,
        } };
    }

    /// Constructs the `OpTypeMatrix` instruction with the required operands.
    pub inline fn OpTypeMatrix(id_result: anytype, column_type: anytype, column_count: u32) Instruction {
        return .{ .type_matrix = .{
            .id_result = builders.id(id_result),
            .column_type = builders.id(column_type),
            .column_count = column_count,
        } };
    }

    /// Constructs the `OpTypeImage` instruction with the required operands.
    pub inline fn OpTypeImage(id_result: anytype, sampled_type: anytype, dim: enums.Dim, depth: u32, arrayed: u32, ms: u32, sampled: u32, image_format: enums.ImageFormat) Instruction {
        return .{ .type_image = .{
            .id_result = builders.id(id_result),
            .sampled_type = builders.id(sampled_type),
            .dim = dim,
            .depth = depth,
            .arrayed = arrayed,
            .ms = ms,
            .sampled = sampled,
            .image_format = image_format,
        } };
    }

    /// Constructs the `OpTypeImage` instruction with all operands.
    pub inline fn OpTypeImageFull(id_result: anytype, sampled_type: anytype, dim: enums.Dim, depth: u32, arrayed: u32, ms: u32, sampled: u32, image_format: enums.ImageFormat, access_qualifier: ?enums.AccessQualifier) Instruction {
        return .{ .type_image = .{
            .id_result = builders.id(id_result),
            .sampled_type = builders.id(sampled_type),
            .dim = dim,
            .depth = depth,
            .arrayed = arrayed,
            .ms = ms,
            .sampled = sampled,
            .image_format = image_format,
            .access_qualifier = access_qualifier,
        } };
    }

    /// Constructs the `OpTypeSampler` instruction with the required operands.
    pub inline fn OpTypeSampler(id_result: anytype) Instruction {
        return .{ .type_sampler = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeSampledImage` instruction with the required operands.
    pub inline fn OpTypeSampledImage(id_result: anytype, image_type: anytype) Instruction {
        return .{ .type_sampled_image = .{
            .id_result = builders.id(id_result),
            .image_type = builders.id(image_type),
        } };
    }

    /// Constructs the `OpTypeArray` instruction with the required operands.
    pub inline fn OpTypeArray(id_result: anytype, element_type: anytype, length: anytype) Instruction {
        return .{ .type_array = .{
            .id_result = builders.id(id_result),
            .element_type = builders.id(element_type),
            .length = builders.id(length),
        } };
    }

    /// Constructs the `OpTypeRuntimeArray` instruction with the required operands.
    pub inline fn OpTypeRuntimeArray(id_result: anytype, element_type: anytype) Instruction {
        return .{ .type_runtime_array = .{
            .id_result = builders.id(id_result),
            .element_type = builders.id(element_type),
        } };
    }

    /// Constructs the `OpTypeStruct` instruction with the required operands.
    pub inline fn OpTypeStruct(id_result: anytype) Instruction {
        return .{ .type_struct = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeStruct` instruction with all operands.
    pub inline fn OpTypeStructFull(id_result: anytype, member_0_type_member_1_type: anytype) Instruction {
        return .{ .type_struct = .{
            .id_result = builders.id(id_result),
            .member_0_type_member_1_type = builders.idSlice(member_0_type_member_1_type),
        } };
    }

    /// Constructs the `OpTypeOpaque` instruction with the required operands.
    pub inline fn OpTypeOpaque(id_result: anytype, the_name_of_the_opaque_type: []const u8) Instruction {
        return .{ .type_opaque = .{
            .id_result = builders.id(id_result),
            .the_name_of_the_opaque_type = the_name_of_the_opaque_type,
        } };
    }

    /// Constructs the `OpTypePointer` instruction with the required operands.
    pub inline fn OpTypePointer(id_result: anytype, storage_class: enums.StorageClass, type_: anytype) Instruction {
        return .{ .type_pointer = .{
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
            .type_ = builders.id(type_),
        } };
    }

    /// Constructs the `OpTypeFunction` instruction with the required operands.
    pub inline fn OpTypeFunction(id_result: anytype, return_type: anytype) Instruction {
        return .{ .type_function = .{
            .id_result = builders.id(id_result),
            .return_type = builders.id(return_type),
        } };
    }

    /// Constructs the `OpTypeFunction` instruction with all operands.
    pub inline fn OpTypeFunctionFull(id_result: anytype, return_type: anytype, parameter_0_type_parameter_1_type: anytype) Instruction {
        return .{ .type_function = .{
            .id_result = builders.id(id_result),
            .return_type = builders.id(return_type),
            .parameter_0_type_parameter_1_type = builders.idSlice(parameter_0_type_parameter_1_type),
        } };
    }

    /// Constructs the `OpTypeEvent` instruction with the required operands.
    pub inline fn OpTypeEvent(id_result: anytype) Instruction {
        return .{ .type_event = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeDeviceEvent` instruction with the required operands.
    pub inline fn OpTypeDeviceEvent(id_result: anytype) Instruction {
        return .{ .type_device_event = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeReserveId` instruction with the required operands.
    pub inline fn OpTypeReserveId(id_result: anytype) Instruction {
        return .{ .type_reserve_id = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeQueue` instruction with the required operands.
    pub inline fn OpTypeQueue(id_result: anytype) Instruction {
        return .{ .type_queue = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypePipe` instruction with the required operands.
    pub inline fn OpTypePipe(id_result: anytype, qualifier: enums.AccessQualifier) Instruction {
        return .{ .type_pipe = .{
            .id_result = builders.id(id_result),
            .qualifier = qualifier,
        } };
    }

    /// Constructs the `OpTypeForwardPointer` instruction with the required operands.
    pub inline fn OpTypeForwardPointer(pointer_type: anytype, storage_class: enums.StorageClass) Instruction {
        return .{ .type_forward_pointer = .{
            .pointer_type = builders.id(pointer_type),
            .storage_class = storage_class,
        } };
    }

    /// Constructs the `OpConstantTrue` instruction with the required operands.
    pub inline fn OpConstantTrue(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .constant_true = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConstantFalse` instruction with the required operands.
    pub inline fn OpConstantFalse(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .constant_false = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConstant` instruction with the required operands.
    pub inline fn OpConstant(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .constant = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.number(value),
        } };
    }

    /// Constructs the `OpConstantComposite` instruction with the required operands.
    pub inline fn OpConstantComposite(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .constant_composite = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConstantComposite` instruction with all operands.
    pub inline fn OpConstantCompositeFull(id_result: anytype, id_result_type: anytype, constituents: anytype) Instruction {
        return .{ .constant_composite = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpConstantSampler` instruction with the required operands.
    pub inline fn OpConstantSampler(id_result: anytype, id_result_type: anytype, sampler_addressing_mode: enums.SamplerAddressingMode, param: u32, sampler_filter_mode: enums.SamplerFilterMode) Instruction {
        return .{ .constant_sampler = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampler_addressing_mode = sampler_addressing_mode,
            .param = param,
            .sampler_filter_mode = sampler_filter_mode,
        } };
    }

    /// Constructs the `OpConstantNull` instruction with the required operands.
    pub inline fn OpConstantNull(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .constant_null = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstantTrue` instruction with the required operands.
    pub inline fn OpSpecConstantTrue(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .spec_constant_true = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstantFalse` instruction with the required operands.
    pub inline fn OpSpecConstantFalse(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .spec_constant_false = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstant` instruction with the required operands.
    pub inline fn OpSpecConstant(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .spec_constant = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.number(value),
        } };
    }

    /// Constructs the `OpSpecConstantComposite` instruction with the required operands.
    pub inline fn OpSpecConstantComposite(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .spec_constant_composite = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstantComposite` instruction with all operands.
    pub inline fn OpSpecConstantCompositeFull(id_result: anytype, id_result_type: anytype, constituents: anytype) Instruction {
        return .{ .spec_constant_composite = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpSpecConstantOp` instruction with the required operands.
    pub inline fn OpSpecConstantOp(id_result: anytype, id_result_type: anytype, opcode: opcodes.Opcode) Instruction {
        return .{ .spec_constant_op = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .opcode = opcode,
        } };
    }

    /// Constructs the `OpFunction` instruction with the required operands.
    pub inline fn OpFunction(id_result: anytype, id_result_type: anytype, function_control: anytype, function_type: anytype) Instruction {
        return .{ .function = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .function_control = enums.FunctionControl.fromAny(function_control),
            .function_type = builders.id(function_type),
        } };
    }

    /// Constructs the `OpFunctionParameter` instruction with the required operands.
    pub inline fn OpFunctionParameter(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .function_parameter = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpFunctionCall` instruction with the required operands.
    pub inline fn OpFunctionCall(id_result: anytype, id_result_type: anytype, function: anytype) Instruction {
        return .{ .function_call = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .function = builders.id(function),
        } };
    }

    /// Constructs the `OpFunctionCall` instruction with all operands.
    pub inline fn OpFunctionCallFull(id_result: anytype, id_result_type: anytype, function: anytype, argument_0_argument_1: anytype) Instruction {
        return .{ .function_call = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .function = builders.id(function),
            .argument_0_argument_1 = builders.idSlice(argument_0_argument_1),
        } };
    }

    /// Constructs the `OpVariable` instruction with the required operands.
    pub inline fn OpVariable(id_result: anytype, id_result_type: anytype, storage_class: enums.StorageClass) Instruction {
        return .{ .variable = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
        } };
    }

    /// Constructs the `OpVariable` instruction with all operands.
    pub inline fn OpVariableFull(id_result: anytype, id_result_type: anytype, storage_class: enums.StorageClass, initializer: anytype) Instruction {
        return .{ .variable = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
            .initializer = builders.optId(initializer),
        } };
    }

    /// Constructs the `OpImageTexelPointer` instruction with the required operands.
    pub inline fn OpImageTexelPointer(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, sample: anytype) Instruction {
        return .{ .image_texel_pointer = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .sample = builders.id(sample),
        } };
    }

    /// Constructs the `OpLoad` instruction with the required operands.
    pub inline fn OpLoad(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .load = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpLoad` instruction with all operands.
    pub inline fn OpLoadFull(id_result: anytype, id_result_type: anytype, pointer: anytype, memory_access: anytype) Instruction {
        return .{ .load = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpStore` instruction with the required operands.
    pub inline fn OpStore(pointer: anytype, object: anytype) Instruction {
        return .{ .store = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
        } };
    }

    /// Constructs the `OpStore` instruction with all operands.
    pub inline fn OpStoreFull(pointer: anytype, object: anytype, memory_access: anytype) Instruction {
        return .{ .store = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpCopyMemory` instruction with the required operands.
    pub inline fn OpCopyMemory(target: anytype, source: anytype) Instruction {
        return .{ .copy_memory = .{
            .target = builders.id(target),
            .source = builders.id(source),
        } };
    }

    /// Constructs the `OpCopyMemory` instruction with all operands.
    pub inline fn OpCopyMemoryFull(target: anytype, source: anytype, memory_access: anytype, memory_access_2: anytype) Instruction {
        return .{ .copy_memory = .{
            .target = builders.id(target),
            .source = builders.id(source),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
            .memory_access_2 = builders.optBit(enums.MemoryAccess, memory_access_2),
        } };
    }

    /// Constructs the `OpCopyMemorySized` instruction with the required operands.
    pub inline fn OpCopyMemorySized(target: anytype, source: anytype, size: anytype) Instruction {
        return .{ .copy_memory_sized = .{
            .target = builders.id(target),
            .source = builders.id(source),
            .size = builders.id(size),
        } };
    }

    /// Constructs the `OpCopyMemorySized` instruction with all operands.
    pub inline fn OpCopyMemorySizedFull(target: anytype, source: anytype, size: anytype, memory_access: anytype, memory_access_2: anytype) Instruction {
        return .{ .copy_memory_sized = .{
            .target = builders.id(target),
            .source = builders.id(source),
            .size = builders.id(size),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
            .memory_access_2 = builders.optBit(enums.MemoryAccess, memory_access_2),
        } };
    }

    /// Constructs the `OpAccessChain` instruction with the required operands.
    pub inline fn OpAccessChain(id_result: anytype, id_result_type: anytype, base: anytype) Instruction {
        return .{ .access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpAccessChain` instruction with all operands.
    pub inline fn OpAccessChainFull(id_result: anytype, id_result_type: anytype, base: anytype, indexes: anytype) Instruction {
        return .{ .access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpInBoundsAccessChain` instruction with the required operands.
    pub inline fn OpInBoundsAccessChain(id_result: anytype, id_result_type: anytype, base: anytype) Instruction {
        return .{ .in_bounds_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpInBoundsAccessChain` instruction with all operands.
    pub inline fn OpInBoundsAccessChainFull(id_result: anytype, id_result_type: anytype, base: anytype, indexes: anytype) Instruction {
        return .{ .in_bounds_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpPtrAccessChain` instruction with the required operands.
    pub inline fn OpPtrAccessChain(id_result: anytype, id_result_type: anytype, base: anytype, element: anytype) Instruction {
        return .{ .ptr_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .element = builders.id(element),
        } };
    }

    /// Constructs the `OpPtrAccessChain` instruction with all operands.
    pub inline fn OpPtrAccessChainFull(id_result: anytype, id_result_type: anytype, base: anytype, element: anytype, indexes: anytype) Instruction {
        return .{ .ptr_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .element = builders.id(element),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpArrayLength` instruction with the required operands.
    pub inline fn OpArrayLength(id_result: anytype, id_result_type: anytype, structure: anytype, array_member: u32) Instruction {
        return .{ .array_length = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .structure = builders.id(structure),
            .array_member = array_member,
        } };
    }

    /// Constructs the `OpGenericPtrMemSemantics` instruction with the required operands.
    pub inline fn OpGenericPtrMemSemantics(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .generic_ptr_mem_semantics = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpInBoundsPtrAccessChain` instruction with the required operands.
    pub inline fn OpInBoundsPtrAccessChain(id_result: anytype, id_result_type: anytype, base: anytype, element: anytype) Instruction {
        return .{ .in_bounds_ptr_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .element = builders.id(element),
        } };
    }

    /// Constructs the `OpInBoundsPtrAccessChain` instruction with all operands.
    pub inline fn OpInBoundsPtrAccessChainFull(id_result: anytype, id_result_type: anytype, base: anytype, element: anytype, indexes: anytype) Instruction {
        return .{ .in_bounds_ptr_access_chain = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .element = builders.id(element),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpDecorate` instruction with the required operands.
    pub inline fn OpDecorate(target: anytype, decoration: anytype) Instruction {
        return .{ .decorate = .{
            .target = builders.id(target),
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpMemberDecorate` instruction with the required operands.
    pub inline fn OpMemberDecorate(structure_type: anytype, member: u32, decoration: anytype) Instruction {
        return .{ .member_decorate = .{
            .structure_type = builders.id(structure_type),
            .member = member,
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpDecorationGroup` instruction with the required operands.
    pub inline fn OpDecorationGroup(id_result: anytype) Instruction {
        return .{ .decoration_group = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpGroupDecorate` instruction with the required operands.
    pub inline fn OpGroupDecorate(decoration_group: anytype) Instruction {
        return .{ .group_decorate = .{
            .decoration_group = builders.id(decoration_group),
        } };
    }

    /// Constructs the `OpGroupDecorate` instruction with all operands.
    pub inline fn OpGroupDecorateFull(decoration_group: anytype, targets: anytype) Instruction {
        return .{ .group_decorate = .{
            .decoration_group = builders.id(decoration_group),
            .targets = builders.idSlice(targets),
        } };
    }

    /// Constructs the `OpGroupMemberDecorate` instruction with the required operands.
    pub inline fn OpGroupMemberDecorate(decoration_group: anytype) Instruction {
        return .{ .group_member_decorate = .{
            .decoration_group = builders.id(decoration_group),
        } };
    }

    /// Constructs the `OpGroupMemberDecorate` instruction with all operands.
    pub inline fn OpGroupMemberDecorateFull(decoration_group: anytype, targets: anytype) Instruction {
        return .{ .group_member_decorate = .{
            .decoration_group = builders.id(decoration_group),
            .targets = builders.pairIdLiteralSlice(targets),
        } };
    }

    /// Constructs the `OpVectorExtractDynamic` instruction with the required operands.
    pub inline fn OpVectorExtractDynamic(id_result: anytype, id_result_type: anytype, vector: anytype, index: anytype) Instruction {
        return .{ .vector_extract_dynamic = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpVectorInsertDynamic` instruction with the required operands.
    pub inline fn OpVectorInsertDynamic(id_result: anytype, id_result_type: anytype, vector: anytype, component: anytype, index: anytype) Instruction {
        return .{ .vector_insert_dynamic = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
            .component = builders.id(component),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpVectorShuffle` instruction with the required operands.
    pub inline fn OpVectorShuffle(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .vector_shuffle = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpVectorShuffle` instruction with all operands.
    pub inline fn OpVectorShuffleFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, components: anytype) Instruction {
        return .{ .vector_shuffle = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .components = builders.u32Slice(components),
        } };
    }

    /// Constructs the `OpCompositeConstruct` instruction with the required operands.
    pub inline fn OpCompositeConstruct(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .composite_construct = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpCompositeConstruct` instruction with all operands.
    pub inline fn OpCompositeConstructFull(id_result: anytype, id_result_type: anytype, constituents: anytype) Instruction {
        return .{ .composite_construct = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpCompositeExtract` instruction with the required operands.
    pub inline fn OpCompositeExtract(id_result: anytype, id_result_type: anytype, composite: anytype) Instruction {
        return .{ .composite_extract = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .composite = builders.id(composite),
        } };
    }

    /// Constructs the `OpCompositeExtract` instruction with all operands.
    pub inline fn OpCompositeExtractFull(id_result: anytype, id_result_type: anytype, composite: anytype, indexes: anytype) Instruction {
        return .{ .composite_extract = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .composite = builders.id(composite),
            .indexes = builders.u32Slice(indexes),
        } };
    }

    /// Constructs the `OpCompositeInsert` instruction with the required operands.
    pub inline fn OpCompositeInsert(id_result: anytype, id_result_type: anytype, object: anytype, composite: anytype) Instruction {
        return .{ .composite_insert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .object = builders.id(object),
            .composite = builders.id(composite),
        } };
    }

    /// Constructs the `OpCompositeInsert` instruction with all operands.
    pub inline fn OpCompositeInsertFull(id_result: anytype, id_result_type: anytype, object: anytype, composite: anytype, indexes: anytype) Instruction {
        return .{ .composite_insert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .object = builders.id(object),
            .composite = builders.id(composite),
            .indexes = builders.u32Slice(indexes),
        } };
    }

    /// Constructs the `OpCopyObject` instruction with the required operands.
    pub inline fn OpCopyObject(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .copy_object = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpTranspose` instruction with the required operands.
    pub inline fn OpTranspose(id_result: anytype, id_result_type: anytype, matrix: anytype) Instruction {
        return .{ .transpose = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
        } };
    }

    /// Constructs the `OpSampledImage` instruction with the required operands.
    pub inline fn OpSampledImage(id_result: anytype, id_result_type: anytype, image: anytype, sampler: anytype) Instruction {
        return .{ .sampled_image = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .sampler = builders.id(sampler),
        } };
    }

    /// Constructs the `OpImageSampleImplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sample_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSampleImplicitLod` instruction with all operands.
    pub inline fn OpImageSampleImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSampleExplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSampleDrefImplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleDrefImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_sample_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageSampleDrefImplicitLod` instruction with all operands.
    pub inline fn OpImageSampleDrefImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSampleDrefExplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleDrefExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_dref_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSampleProjImplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleProjImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sample_proj_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSampleProjImplicitLod` instruction with all operands.
    pub inline fn OpImageSampleProjImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_proj_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSampleProjExplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleProjExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_proj_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSampleProjDrefImplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleProjDrefImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_sample_proj_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageSampleProjDrefImplicitLod` instruction with all operands.
    pub inline fn OpImageSampleProjDrefImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_proj_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSampleProjDrefExplicitLod` instruction with the required operands.
    pub inline fn OpImageSampleProjDrefExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_proj_dref_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageFetch` instruction with the required operands.
    pub inline fn OpImageFetch(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .image_fetch = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageFetch` instruction with all operands.
    pub inline fn OpImageFetchFull(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_fetch = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageGather` instruction with the required operands.
    pub inline fn OpImageGather(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype) Instruction {
        return .{ .image_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
        } };
    }

    /// Constructs the `OpImageGather` instruction with all operands.
    pub inline fn OpImageGatherFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype, image_operands: anytype) Instruction {
        return .{ .image_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageDrefGather` instruction with the required operands.
    pub inline fn OpImageDrefGather(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_dref_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageDrefGather` instruction with all operands.
    pub inline fn OpImageDrefGatherFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_dref_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageRead` instruction with the required operands.
    pub inline fn OpImageRead(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .image_read = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageRead` instruction with all operands.
    pub inline fn OpImageReadFull(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_read = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageWrite` instruction with the required operands.
    pub inline fn OpImageWrite(image: anytype, coordinate: anytype, texel: anytype) Instruction {
        return .{ .image_write = .{
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .texel = builders.id(texel),
        } };
    }

    /// Constructs the `OpImageWrite` instruction with all operands.
    pub inline fn OpImageWriteFull(image: anytype, coordinate: anytype, texel: anytype, image_operands: anytype) Instruction {
        return .{ .image_write = .{
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .texel = builders.id(texel),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImage` instruction with the required operands.
    pub inline fn OpImage(id_result: anytype, id_result_type: anytype, sampled_image: anytype) Instruction {
        return .{ .image = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
        } };
    }

    /// Constructs the `OpImageQueryFormat` instruction with the required operands.
    pub inline fn OpImageQueryFormat(id_result: anytype, id_result_type: anytype, image: anytype) Instruction {
        return .{ .image_query_format = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
        } };
    }

    /// Constructs the `OpImageQueryOrder` instruction with the required operands.
    pub inline fn OpImageQueryOrder(id_result: anytype, id_result_type: anytype, image: anytype) Instruction {
        return .{ .image_query_order = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
        } };
    }

    /// Constructs the `OpImageQuerySizeLod` instruction with the required operands.
    pub inline fn OpImageQuerySizeLod(id_result: anytype, id_result_type: anytype, image: anytype, level_of_detail: anytype) Instruction {
        return .{ .image_query_size_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .level_of_detail = builders.id(level_of_detail),
        } };
    }

    /// Constructs the `OpImageQuerySize` instruction with the required operands.
    pub inline fn OpImageQuerySize(id_result: anytype, id_result_type: anytype, image: anytype) Instruction {
        return .{ .image_query_size = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
        } };
    }

    /// Constructs the `OpImageQueryLod` instruction with the required operands.
    pub inline fn OpImageQueryLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype) Instruction {
        return .{ .image_query_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageQueryLevels` instruction with the required operands.
    pub inline fn OpImageQueryLevels(id_result: anytype, id_result_type: anytype, image: anytype) Instruction {
        return .{ .image_query_levels = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
        } };
    }

    /// Constructs the `OpImageQuerySamples` instruction with the required operands.
    pub inline fn OpImageQuerySamples(id_result: anytype, id_result_type: anytype, image: anytype) Instruction {
        return .{ .image_query_samples = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
        } };
    }

    /// Constructs the `OpConvertFToU` instruction with the required operands.
    pub inline fn OpConvertFToU(id_result: anytype, id_result_type: anytype, float_value: anytype) Instruction {
        return .{ .convert_f_to_u = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .float_value = builders.id(float_value),
        } };
    }

    /// Constructs the `OpConvertFToS` instruction with the required operands.
    pub inline fn OpConvertFToS(id_result: anytype, id_result_type: anytype, float_value: anytype) Instruction {
        return .{ .convert_f_to_s = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .float_value = builders.id(float_value),
        } };
    }

    /// Constructs the `OpConvertSToF` instruction with the required operands.
    pub inline fn OpConvertSToF(id_result: anytype, id_result_type: anytype, signed_value: anytype) Instruction {
        return .{ .convert_s_to_f = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .signed_value = builders.id(signed_value),
        } };
    }

    /// Constructs the `OpConvertUToF` instruction with the required operands.
    pub inline fn OpConvertUToF(id_result: anytype, id_result_type: anytype, unsigned_value: anytype) Instruction {
        return .{ .convert_u_to_f = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .unsigned_value = builders.id(unsigned_value),
        } };
    }

    /// Constructs the `OpUConvert` instruction with the required operands.
    pub inline fn OpUConvert(id_result: anytype, id_result_type: anytype, unsigned_value: anytype) Instruction {
        return .{ .u_convert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .unsigned_value = builders.id(unsigned_value),
        } };
    }

    /// Constructs the `OpSConvert` instruction with the required operands.
    pub inline fn OpSConvert(id_result: anytype, id_result_type: anytype, signed_value: anytype) Instruction {
        return .{ .s_convert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .signed_value = builders.id(signed_value),
        } };
    }

    /// Constructs the `OpFConvert` instruction with the required operands.
    pub inline fn OpFConvert(id_result: anytype, id_result_type: anytype, float_value: anytype) Instruction {
        return .{ .f_convert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .float_value = builders.id(float_value),
        } };
    }

    /// Constructs the `OpQuantizeToF16` instruction with the required operands.
    pub inline fn OpQuantizeToF16(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .quantize_to_f16 = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpConvertPtrToU` instruction with the required operands.
    pub inline fn OpConvertPtrToU(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .convert_ptr_to_u = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpSatConvertSToU` instruction with the required operands.
    pub inline fn OpSatConvertSToU(id_result: anytype, id_result_type: anytype, signed_value: anytype) Instruction {
        return .{ .sat_convert_s_to_u = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .signed_value = builders.id(signed_value),
        } };
    }

    /// Constructs the `OpSatConvertUToS` instruction with the required operands.
    pub inline fn OpSatConvertUToS(id_result: anytype, id_result_type: anytype, unsigned_value: anytype) Instruction {
        return .{ .sat_convert_u_to_s = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .unsigned_value = builders.id(unsigned_value),
        } };
    }

    /// Constructs the `OpConvertUToPtr` instruction with the required operands.
    pub inline fn OpConvertUToPtr(id_result: anytype, id_result_type: anytype, integer_value: anytype) Instruction {
        return .{ .convert_u_to_ptr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .integer_value = builders.id(integer_value),
        } };
    }

    /// Constructs the `OpPtrCastToGeneric` instruction with the required operands.
    pub inline fn OpPtrCastToGeneric(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .ptr_cast_to_generic = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpGenericCastToPtr` instruction with the required operands.
    pub inline fn OpGenericCastToPtr(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .generic_cast_to_ptr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpGenericCastToPtrExplicit` instruction with the required operands.
    pub inline fn OpGenericCastToPtrExplicit(id_result: anytype, id_result_type: anytype, pointer: anytype, storage: enums.StorageClass) Instruction {
        return .{ .generic_cast_to_ptr_explicit = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .storage = storage,
        } };
    }

    /// Constructs the `OpBitcast` instruction with the required operands.
    pub inline fn OpBitcast(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .bitcast = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpSNegate` instruction with the required operands.
    pub inline fn OpSNegate(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .s_negate = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpFNegate` instruction with the required operands.
    pub inline fn OpFNegate(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .f_negate = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpIAdd` instruction with the required operands.
    pub inline fn OpIAdd(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFAdd` instruction with the required operands.
    pub inline fn OpFAdd(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpISub` instruction with the required operands.
    pub inline fn OpISub(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_sub = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFSub` instruction with the required operands.
    pub inline fn OpFSub(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_sub = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpIMul` instruction with the required operands.
    pub inline fn OpIMul(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFMul` instruction with the required operands.
    pub inline fn OpFMul(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUDiv` instruction with the required operands.
    pub inline fn OpUDiv(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_div = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSDiv` instruction with the required operands.
    pub inline fn OpSDiv(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_div = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFDiv` instruction with the required operands.
    pub inline fn OpFDiv(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_div = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUMod` instruction with the required operands.
    pub inline fn OpUMod(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_mod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSRem` instruction with the required operands.
    pub inline fn OpSRem(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_rem = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSMod` instruction with the required operands.
    pub inline fn OpSMod(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_mod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFRem` instruction with the required operands.
    pub inline fn OpFRem(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_rem = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFMod` instruction with the required operands.
    pub inline fn OpFMod(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_mod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpVectorTimesScalar` instruction with the required operands.
    pub inline fn OpVectorTimesScalar(id_result: anytype, id_result_type: anytype, vector: anytype, scalar: anytype) Instruction {
        return .{ .vector_times_scalar = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
            .scalar = builders.id(scalar),
        } };
    }

    /// Constructs the `OpMatrixTimesScalar` instruction with the required operands.
    pub inline fn OpMatrixTimesScalar(id_result: anytype, id_result_type: anytype, matrix: anytype, scalar: anytype) Instruction {
        return .{ .matrix_times_scalar = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .scalar = builders.id(scalar),
        } };
    }

    /// Constructs the `OpVectorTimesMatrix` instruction with the required operands.
    pub inline fn OpVectorTimesMatrix(id_result: anytype, id_result_type: anytype, vector: anytype, matrix: anytype) Instruction {
        return .{ .vector_times_matrix = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
            .matrix = builders.id(matrix),
        } };
    }

    /// Constructs the `OpMatrixTimesVector` instruction with the required operands.
    pub inline fn OpMatrixTimesVector(id_result: anytype, id_result_type: anytype, matrix: anytype, vector: anytype) Instruction {
        return .{ .matrix_times_vector = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .vector = builders.id(vector),
        } };
    }

    /// Constructs the `OpMatrixTimesMatrix` instruction with the required operands.
    pub inline fn OpMatrixTimesMatrix(id_result: anytype, id_result_type: anytype, left_matrix: anytype, right_matrix: anytype) Instruction {
        return .{ .matrix_times_matrix = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .left_matrix = builders.id(left_matrix),
            .right_matrix = builders.id(right_matrix),
        } };
    }

    /// Constructs the `OpOuterProduct` instruction with the required operands.
    pub inline fn OpOuterProduct(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .outer_product = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpDot` instruction with the required operands.
    pub inline fn OpDot(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpIAddCarry` instruction with the required operands.
    pub inline fn OpIAddCarry(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_add_carry = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpISubBorrow` instruction with the required operands.
    pub inline fn OpISubBorrow(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_sub_borrow = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUMulExtended` instruction with the required operands.
    pub inline fn OpUMulExtended(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_mul_extended = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSMulExtended` instruction with the required operands.
    pub inline fn OpSMulExtended(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_mul_extended = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpAny` instruction with the required operands.
    pub inline fn OpAny(id_result: anytype, id_result_type: anytype, vector: anytype) Instruction {
        return .{ .any = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
        } };
    }

    /// Constructs the `OpAll` instruction with the required operands.
    pub inline fn OpAll(id_result: anytype, id_result_type: anytype, vector: anytype) Instruction {
        return .{ .all = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector = builders.id(vector),
        } };
    }

    /// Constructs the `OpIsNan` instruction with the required operands.
    pub inline fn OpIsNan(id_result: anytype, id_result_type: anytype, x: anytype) Instruction {
        return .{ .is_nan = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpIsInf` instruction with the required operands.
    pub inline fn OpIsInf(id_result: anytype, id_result_type: anytype, x: anytype) Instruction {
        return .{ .is_inf = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpIsFinite` instruction with the required operands.
    pub inline fn OpIsFinite(id_result: anytype, id_result_type: anytype, x: anytype) Instruction {
        return .{ .is_finite = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpIsNormal` instruction with the required operands.
    pub inline fn OpIsNormal(id_result: anytype, id_result_type: anytype, x: anytype) Instruction {
        return .{ .is_normal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpSignBitSet` instruction with the required operands.
    pub inline fn OpSignBitSet(id_result: anytype, id_result_type: anytype, x: anytype) Instruction {
        return .{ .sign_bit_set = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpLessOrGreater` instruction with the required operands.
    pub inline fn OpLessOrGreater(id_result: anytype, id_result_type: anytype, x: anytype, y: anytype) Instruction {
        return .{ .less_or_greater = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
            .y = builders.id(y),
        } };
    }

    /// Constructs the `OpOrdered` instruction with the required operands.
    pub inline fn OpOrdered(id_result: anytype, id_result_type: anytype, x: anytype, y: anytype) Instruction {
        return .{ .ordered = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
            .y = builders.id(y),
        } };
    }

    /// Constructs the `OpUnordered` instruction with the required operands.
    pub inline fn OpUnordered(id_result: anytype, id_result_type: anytype, x: anytype, y: anytype) Instruction {
        return .{ .unordered = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .x = builders.id(x),
            .y = builders.id(y),
        } };
    }

    /// Constructs the `OpLogicalEqual` instruction with the required operands.
    pub inline fn OpLogicalEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .logical_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpLogicalNotEqual` instruction with the required operands.
    pub inline fn OpLogicalNotEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .logical_not_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpLogicalOr` instruction with the required operands.
    pub inline fn OpLogicalOr(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .logical_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpLogicalAnd` instruction with the required operands.
    pub inline fn OpLogicalAnd(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .logical_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpLogicalNot` instruction with the required operands.
    pub inline fn OpLogicalNot(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .logical_not = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpSelect` instruction with the required operands.
    pub inline fn OpSelect(id_result: anytype, id_result_type: anytype, condition: anytype, object_1: anytype, object_2: anytype) Instruction {
        return .{ .select = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .condition = builders.id(condition),
            .object_1 = builders.id(object_1),
            .object_2 = builders.id(object_2),
        } };
    }

    /// Constructs the `OpIEqual` instruction with the required operands.
    pub inline fn OpIEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpINotEqual` instruction with the required operands.
    pub inline fn OpINotEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_not_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUGreaterThan` instruction with the required operands.
    pub inline fn OpUGreaterThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_greater_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSGreaterThan` instruction with the required operands.
    pub inline fn OpSGreaterThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_greater_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUGreaterThanEqual` instruction with the required operands.
    pub inline fn OpUGreaterThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_greater_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSGreaterThanEqual` instruction with the required operands.
    pub inline fn OpSGreaterThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_greater_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpULessThan` instruction with the required operands.
    pub inline fn OpULessThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_less_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSLessThan` instruction with the required operands.
    pub inline fn OpSLessThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_less_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpULessThanEqual` instruction with the required operands.
    pub inline fn OpULessThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_less_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpSLessThanEqual` instruction with the required operands.
    pub inline fn OpSLessThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .s_less_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdEqual` instruction with the required operands.
    pub inline fn OpFOrdEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordEqual` instruction with the required operands.
    pub inline fn OpFUnordEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdNotEqual` instruction with the required operands.
    pub inline fn OpFOrdNotEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_not_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordNotEqual` instruction with the required operands.
    pub inline fn OpFUnordNotEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_not_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdLessThan` instruction with the required operands.
    pub inline fn OpFOrdLessThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_less_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordLessThan` instruction with the required operands.
    pub inline fn OpFUnordLessThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_less_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdGreaterThan` instruction with the required operands.
    pub inline fn OpFOrdGreaterThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_greater_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordGreaterThan` instruction with the required operands.
    pub inline fn OpFUnordGreaterThan(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_greater_than = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdLessThanEqual` instruction with the required operands.
    pub inline fn OpFOrdLessThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_less_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordLessThanEqual` instruction with the required operands.
    pub inline fn OpFUnordLessThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_less_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFOrdGreaterThanEqual` instruction with the required operands.
    pub inline fn OpFOrdGreaterThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_ord_greater_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpFUnordGreaterThanEqual` instruction with the required operands.
    pub inline fn OpFUnordGreaterThanEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .f_unord_greater_than_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpShiftRightLogical` instruction with the required operands.
    pub inline fn OpShiftRightLogical(id_result: anytype, id_result_type: anytype, base: anytype, shift: anytype) Instruction {
        return .{ .shift_right_logical = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .shift = builders.id(shift),
        } };
    }

    /// Constructs the `OpShiftRightArithmetic` instruction with the required operands.
    pub inline fn OpShiftRightArithmetic(id_result: anytype, id_result_type: anytype, base: anytype, shift: anytype) Instruction {
        return .{ .shift_right_arithmetic = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .shift = builders.id(shift),
        } };
    }

    /// Constructs the `OpShiftLeftLogical` instruction with the required operands.
    pub inline fn OpShiftLeftLogical(id_result: anytype, id_result_type: anytype, base: anytype, shift: anytype) Instruction {
        return .{ .shift_left_logical = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .shift = builders.id(shift),
        } };
    }

    /// Constructs the `OpBitwiseOr` instruction with the required operands.
    pub inline fn OpBitwiseOr(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .bitwise_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpBitwiseXor` instruction with the required operands.
    pub inline fn OpBitwiseXor(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .bitwise_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpBitwiseAnd` instruction with the required operands.
    pub inline fn OpBitwiseAnd(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .bitwise_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpNot` instruction with the required operands.
    pub inline fn OpNot(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .not = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpBitFieldInsert` instruction with the required operands.
    pub inline fn OpBitFieldInsert(id_result: anytype, id_result_type: anytype, base: anytype, insert: anytype, offset: anytype, count: anytype) Instruction {
        return .{ .bit_field_insert = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .insert = builders.id(insert),
            .offset = builders.id(offset),
            .count = builders.id(count),
        } };
    }

    /// Constructs the `OpBitFieldSExtract` instruction with the required operands.
    pub inline fn OpBitFieldSExtract(id_result: anytype, id_result_type: anytype, base: anytype, offset: anytype, count: anytype) Instruction {
        return .{ .bit_field_s_extract = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .offset = builders.id(offset),
            .count = builders.id(count),
        } };
    }

    /// Constructs the `OpBitFieldUExtract` instruction with the required operands.
    pub inline fn OpBitFieldUExtract(id_result: anytype, id_result_type: anytype, base: anytype, offset: anytype, count: anytype) Instruction {
        return .{ .bit_field_u_extract = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .offset = builders.id(offset),
            .count = builders.id(count),
        } };
    }

    /// Constructs the `OpBitReverse` instruction with the required operands.
    pub inline fn OpBitReverse(id_result: anytype, id_result_type: anytype, base: anytype) Instruction {
        return .{ .bit_reverse = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpBitCount` instruction with the required operands.
    pub inline fn OpBitCount(id_result: anytype, id_result_type: anytype, base: anytype) Instruction {
        return .{ .bit_count = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpDPdx` instruction with the required operands.
    pub inline fn OpDPdx(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpDPdy` instruction with the required operands.
    pub inline fn OpDPdy(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdy = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpFwidth` instruction with the required operands.
    pub inline fn OpFwidth(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .fwidth = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpDPdxFine` instruction with the required operands.
    pub inline fn OpDPdxFine(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdx_fine = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpDPdyFine` instruction with the required operands.
    pub inline fn OpDPdyFine(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdy_fine = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpFwidthFine` instruction with the required operands.
    pub inline fn OpFwidthFine(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .fwidth_fine = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpDPdxCoarse` instruction with the required operands.
    pub inline fn OpDPdxCoarse(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdx_coarse = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpDPdyCoarse` instruction with the required operands.
    pub inline fn OpDPdyCoarse(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .d_pdy_coarse = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpFwidthCoarse` instruction with the required operands.
    pub inline fn OpFwidthCoarse(id_result: anytype, id_result_type: anytype, p: anytype) Instruction {
        return .{ .fwidth_coarse = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .p = builders.id(p),
        } };
    }

    /// Constructs the `OpEmitStreamVertex` instruction with the required operands.
    pub inline fn OpEmitStreamVertex(stream: anytype) Instruction {
        return .{ .emit_stream_vertex = .{
            .stream = builders.id(stream),
        } };
    }

    /// Constructs the `OpEndStreamPrimitive` instruction with the required operands.
    pub inline fn OpEndStreamPrimitive(stream: anytype) Instruction {
        return .{ .end_stream_primitive = .{
            .stream = builders.id(stream),
        } };
    }

    /// Constructs the `OpControlBarrier` instruction with the required operands.
    pub inline fn OpControlBarrier(execution: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .control_barrier = .{
            .execution = builders.id(execution),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpMemoryBarrier` instruction with the required operands.
    pub inline fn OpMemoryBarrier(memory: anytype, semantics: anytype) Instruction {
        return .{ .memory_barrier = .{
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpAtomicLoad` instruction with the required operands.
    pub inline fn OpAtomicLoad(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .atomic_load = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpAtomicStore` instruction with the required operands.
    pub inline fn OpAtomicStore(pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_store = .{
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicExchange` instruction with the required operands.
    pub inline fn OpAtomicExchange(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_exchange = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicCompareExchange` instruction with the required operands.
    pub inline fn OpAtomicCompareExchange(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, equal: anytype, unequal: anytype, value: anytype, comparator: anytype) Instruction {
        return .{ .atomic_compare_exchange = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .equal = builders.id(equal),
            .unequal = builders.id(unequal),
            .value = builders.id(value),
            .comparator = builders.id(comparator),
        } };
    }

    /// Constructs the `OpAtomicCompareExchangeWeak` instruction with the required operands.
    pub inline fn OpAtomicCompareExchangeWeak(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, equal: anytype, unequal: anytype, value: anytype, comparator: anytype) Instruction {
        return .{ .atomic_compare_exchange_weak = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .equal = builders.id(equal),
            .unequal = builders.id(unequal),
            .value = builders.id(value),
            .comparator = builders.id(comparator),
        } };
    }

    /// Constructs the `OpAtomicIIncrement` instruction with the required operands.
    pub inline fn OpAtomicIIncrement(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .atomic_i_increment = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpAtomicIDecrement` instruction with the required operands.
    pub inline fn OpAtomicIDecrement(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .atomic_i_decrement = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpAtomicIAdd` instruction with the required operands.
    pub inline fn OpAtomicIAdd(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_i_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicISub` instruction with the required operands.
    pub inline fn OpAtomicISub(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_i_sub = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicSMin` instruction with the required operands.
    pub inline fn OpAtomicSMin(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_s_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicUMin` instruction with the required operands.
    pub inline fn OpAtomicUMin(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_u_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicSMax` instruction with the required operands.
    pub inline fn OpAtomicSMax(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_s_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicUMax` instruction with the required operands.
    pub inline fn OpAtomicUMax(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_u_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicAnd` instruction with the required operands.
    pub inline fn OpAtomicAnd(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicOr` instruction with the required operands.
    pub inline fn OpAtomicOr(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicXor` instruction with the required operands.
    pub inline fn OpAtomicXor(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpPhi` instruction with the required operands.
    pub inline fn OpPhi(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .phi = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpPhi` instruction with all operands.
    pub inline fn OpPhiFull(id_result: anytype, id_result_type: anytype, variable_parent: anytype) Instruction {
        return .{ .phi = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .variable_parent = builders.pairIdIdSlice(variable_parent),
        } };
    }

    /// Constructs the `OpLoopMerge` instruction with the required operands.
    pub inline fn OpLoopMerge(merge_block: anytype, continue_target: anytype, loop_control: anytype) Instruction {
        return .{ .loop_merge = .{
            .merge_block = builders.id(merge_block),
            .continue_target = builders.id(continue_target),
            .loop_control = enums.LoopControl.fromAny(loop_control),
        } };
    }

    /// Constructs the `OpSelectionMerge` instruction with the required operands.
    pub inline fn OpSelectionMerge(merge_block: anytype, selection_control: anytype) Instruction {
        return .{ .selection_merge = .{
            .merge_block = builders.id(merge_block),
            .selection_control = enums.SelectionControl.fromAny(selection_control),
        } };
    }

    /// Constructs the `OpLabel` instruction with the required operands.
    pub inline fn OpLabel(id_result: anytype) Instruction {
        return .{ .label = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpBranch` instruction with the required operands.
    pub inline fn OpBranch(target_label: anytype) Instruction {
        return .{ .branch = .{
            .target_label = builders.id(target_label),
        } };
    }

    /// Constructs the `OpBranchConditional` instruction with the required operands.
    pub inline fn OpBranchConditional(condition: anytype, true_label: anytype, false_label: anytype) Instruction {
        return .{ .branch_conditional = .{
            .condition = builders.id(condition),
            .true_label = builders.id(true_label),
            .false_label = builders.id(false_label),
        } };
    }

    /// Constructs the `OpBranchConditional` instruction with all operands.
    pub inline fn OpBranchConditionalFull(condition: anytype, true_label: anytype, false_label: anytype, branch_weights: anytype) Instruction {
        return .{ .branch_conditional = .{
            .condition = builders.id(condition),
            .true_label = builders.id(true_label),
            .false_label = builders.id(false_label),
            .branch_weights = builders.u32Slice(branch_weights),
        } };
    }

    /// Constructs the `OpSwitch` instruction with the required operands.
    pub inline fn OpSwitch(selector: anytype, default: anytype) Instruction {
        return .{ .switch_ = .{
            .selector = builders.id(selector),
            .default = builders.id(default),
        } };
    }

    /// Constructs the `OpSwitch` instruction with all operands.
    pub inline fn OpSwitchFull(selector: anytype, default: anytype, target: anytype) Instruction {
        return .{ .switch_ = .{
            .selector = builders.id(selector),
            .default = builders.id(default),
            .target = builders.pairLiteralIdSlice(target),
        } };
    }

    /// Constructs the `OpReturnValue` instruction with the required operands.
    pub inline fn OpReturnValue(value: anytype) Instruction {
        return .{ .return_value = .{
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpLifetimeStart` instruction with the required operands.
    pub inline fn OpLifetimeStart(pointer: anytype, size: u32) Instruction {
        return .{ .lifetime_start = .{
            .pointer = builders.id(pointer),
            .size = size,
        } };
    }

    /// Constructs the `OpLifetimeStop` instruction with the required operands.
    pub inline fn OpLifetimeStop(pointer: anytype, size: u32) Instruction {
        return .{ .lifetime_stop = .{
            .pointer = builders.id(pointer),
            .size = size,
        } };
    }

    /// Constructs the `OpGroupAsyncCopy` instruction with the required operands.
    pub inline fn OpGroupAsyncCopy(id_result: anytype, id_result_type: anytype, execution: anytype, destination: anytype, source: anytype, num_elements: anytype, stride: anytype, event: anytype) Instruction {
        return .{ .group_async_copy = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .destination = builders.id(destination),
            .source = builders.id(source),
            .num_elements = builders.id(num_elements),
            .stride = builders.id(stride),
            .event = builders.id(event),
        } };
    }

    /// Constructs the `OpGroupWaitEvents` instruction with the required operands.
    pub inline fn OpGroupWaitEvents(execution: anytype, num_events: anytype, events_list: anytype) Instruction {
        return .{ .group_wait_events = .{
            .execution = builders.id(execution),
            .num_events = builders.id(num_events),
            .events_list = builders.id(events_list),
        } };
    }

    /// Constructs the `OpGroupAll` instruction with the required operands.
    pub inline fn OpGroupAll(id_result: anytype, id_result_type: anytype, execution: anytype, predicate: anytype) Instruction {
        return .{ .group_all = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupAny` instruction with the required operands.
    pub inline fn OpGroupAny(id_result: anytype, id_result_type: anytype, execution: anytype, predicate: anytype) Instruction {
        return .{ .group_any = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupBroadcast` instruction with the required operands.
    pub inline fn OpGroupBroadcast(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, local_id: anytype) Instruction {
        return .{ .group_broadcast = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .local_id = builders.id(local_id),
        } };
    }

    /// Constructs the `OpGroupIAdd` instruction with the required operands.
    pub inline fn OpGroupIAdd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_i_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFAdd` instruction with the required operands.
    pub inline fn OpGroupFAdd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFMin` instruction with the required operands.
    pub inline fn OpGroupFMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupUMin` instruction with the required operands.
    pub inline fn OpGroupUMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_u_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupSMin` instruction with the required operands.
    pub inline fn OpGroupSMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_s_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFMax` instruction with the required operands.
    pub inline fn OpGroupFMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupUMax` instruction with the required operands.
    pub inline fn OpGroupUMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_u_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupSMax` instruction with the required operands.
    pub inline fn OpGroupSMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_s_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpReadPipe` instruction with the required operands.
    pub inline fn OpReadPipe(id_result: anytype, id_result_type: anytype, pipe: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .read_pipe = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpWritePipe` instruction with the required operands.
    pub inline fn OpWritePipe(id_result: anytype, id_result_type: anytype, pipe: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .write_pipe = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpReservedReadPipe` instruction with the required operands.
    pub inline fn OpReservedReadPipe(id_result: anytype, id_result_type: anytype, pipe: anytype, reserve_id: anytype, index: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .reserved_read_pipe = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .index = builders.id(index),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpReservedWritePipe` instruction with the required operands.
    pub inline fn OpReservedWritePipe(id_result: anytype, id_result_type: anytype, pipe: anytype, reserve_id: anytype, index: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .reserved_write_pipe = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .index = builders.id(index),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpReserveReadPipePackets` instruction with the required operands.
    pub inline fn OpReserveReadPipePackets(id_result: anytype, id_result_type: anytype, pipe: anytype, num_packets: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .reserve_read_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .num_packets = builders.id(num_packets),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpReserveWritePipePackets` instruction with the required operands.
    pub inline fn OpReserveWritePipePackets(id_result: anytype, id_result_type: anytype, pipe: anytype, num_packets: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .reserve_write_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .num_packets = builders.id(num_packets),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpCommitReadPipe` instruction with the required operands.
    pub inline fn OpCommitReadPipe(pipe: anytype, reserve_id: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .commit_read_pipe = .{
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpCommitWritePipe` instruction with the required operands.
    pub inline fn OpCommitWritePipe(pipe: anytype, reserve_id: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .commit_write_pipe = .{
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpIsValidReserveId` instruction with the required operands.
    pub inline fn OpIsValidReserveId(id_result: anytype, id_result_type: anytype, reserve_id: anytype) Instruction {
        return .{ .is_valid_reserve_id = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .reserve_id = builders.id(reserve_id),
        } };
    }

    /// Constructs the `OpGetNumPipePackets` instruction with the required operands.
    pub inline fn OpGetNumPipePackets(id_result: anytype, id_result_type: anytype, pipe: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .get_num_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpGetMaxPipePackets` instruction with the required operands.
    pub inline fn OpGetMaxPipePackets(id_result: anytype, id_result_type: anytype, pipe: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .get_max_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe = builders.id(pipe),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpGroupReserveReadPipePackets` instruction with the required operands.
    pub inline fn OpGroupReserveReadPipePackets(id_result: anytype, id_result_type: anytype, execution: anytype, pipe: anytype, num_packets: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .group_reserve_read_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .pipe = builders.id(pipe),
            .num_packets = builders.id(num_packets),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpGroupReserveWritePipePackets` instruction with the required operands.
    pub inline fn OpGroupReserveWritePipePackets(id_result: anytype, id_result_type: anytype, execution: anytype, pipe: anytype, num_packets: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .group_reserve_write_pipe_packets = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .pipe = builders.id(pipe),
            .num_packets = builders.id(num_packets),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpGroupCommitReadPipe` instruction with the required operands.
    pub inline fn OpGroupCommitReadPipe(execution: anytype, pipe: anytype, reserve_id: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .group_commit_read_pipe = .{
            .execution = builders.id(execution),
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpGroupCommitWritePipe` instruction with the required operands.
    pub inline fn OpGroupCommitWritePipe(execution: anytype, pipe: anytype, reserve_id: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .group_commit_write_pipe = .{
            .execution = builders.id(execution),
            .pipe = builders.id(pipe),
            .reserve_id = builders.id(reserve_id),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpEnqueueMarker` instruction with the required operands.
    pub inline fn OpEnqueueMarker(id_result: anytype, id_result_type: anytype, queue: anytype, num_events: anytype, wait_events: anytype, ret_event: anytype) Instruction {
        return .{ .enqueue_marker = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .queue = builders.id(queue),
            .num_events = builders.id(num_events),
            .wait_events = builders.id(wait_events),
            .ret_event = builders.id(ret_event),
        } };
    }

    /// Constructs the `OpEnqueueKernel` instruction with the required operands.
    pub inline fn OpEnqueueKernel(id_result: anytype, id_result_type: anytype, queue: anytype, flags: anytype, nd_range: anytype, num_events: anytype, wait_events: anytype, ret_event: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .enqueue_kernel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .queue = builders.id(queue),
            .flags = builders.id(flags),
            .nd_range = builders.id(nd_range),
            .num_events = builders.id(num_events),
            .wait_events = builders.id(wait_events),
            .ret_event = builders.id(ret_event),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpEnqueueKernel` instruction with all operands.
    pub inline fn OpEnqueueKernelFull(id_result: anytype, id_result_type: anytype, queue: anytype, flags: anytype, nd_range: anytype, num_events: anytype, wait_events: anytype, ret_event: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype, local_size: anytype) Instruction {
        return .{ .enqueue_kernel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .queue = builders.id(queue),
            .flags = builders.id(flags),
            .nd_range = builders.id(nd_range),
            .num_events = builders.id(num_events),
            .wait_events = builders.id(wait_events),
            .ret_event = builders.id(ret_event),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
            .local_size = builders.idSlice(local_size),
        } };
    }

    /// Constructs the `OpGetKernelNDrangeSubGroupCount` instruction with the required operands.
    pub inline fn OpGetKernelNDrangeSubGroupCount(id_result: anytype, id_result_type: anytype, nd_range: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_n_drange_sub_group_count = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .nd_range = builders.id(nd_range),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpGetKernelNDrangeMaxSubGroupSize` instruction with the required operands.
    pub inline fn OpGetKernelNDrangeMaxSubGroupSize(id_result: anytype, id_result_type: anytype, nd_range: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_n_drange_max_sub_group_size = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .nd_range = builders.id(nd_range),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpGetKernelWorkGroupSize` instruction with the required operands.
    pub inline fn OpGetKernelWorkGroupSize(id_result: anytype, id_result_type: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_work_group_size = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpGetKernelPreferredWorkGroupSizeMultiple` instruction with the required operands.
    pub inline fn OpGetKernelPreferredWorkGroupSizeMultiple(id_result: anytype, id_result_type: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_preferred_work_group_size_multiple = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpRetainEvent` instruction with the required operands.
    pub inline fn OpRetainEvent(event: anytype) Instruction {
        return .{ .retain_event = .{
            .event = builders.id(event),
        } };
    }

    /// Constructs the `OpReleaseEvent` instruction with the required operands.
    pub inline fn OpReleaseEvent(event: anytype) Instruction {
        return .{ .release_event = .{
            .event = builders.id(event),
        } };
    }

    /// Constructs the `OpCreateUserEvent` instruction with the required operands.
    pub inline fn OpCreateUserEvent(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .create_user_event = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpIsValidEvent` instruction with the required operands.
    pub inline fn OpIsValidEvent(id_result: anytype, id_result_type: anytype, event: anytype) Instruction {
        return .{ .is_valid_event = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .event = builders.id(event),
        } };
    }

    /// Constructs the `OpSetUserEventStatus` instruction with the required operands.
    pub inline fn OpSetUserEventStatus(event: anytype, status: anytype) Instruction {
        return .{ .set_user_event_status = .{
            .event = builders.id(event),
            .status = builders.id(status),
        } };
    }

    /// Constructs the `OpCaptureEventProfilingInfo` instruction with the required operands.
    pub inline fn OpCaptureEventProfilingInfo(event: anytype, profiling_info: anytype, value: anytype) Instruction {
        return .{ .capture_event_profiling_info = .{
            .event = builders.id(event),
            .profiling_info = builders.id(profiling_info),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGetDefaultQueue` instruction with the required operands.
    pub inline fn OpGetDefaultQueue(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .get_default_queue = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpBuildNDRange` instruction with the required operands.
    pub inline fn OpBuildNDRange(id_result: anytype, id_result_type: anytype, global_work_size: anytype, local_work_size: anytype, global_work_offset: anytype) Instruction {
        return .{ .build_nd_range = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .global_work_size = builders.id(global_work_size),
            .local_work_size = builders.id(local_work_size),
            .global_work_offset = builders.id(global_work_offset),
        } };
    }

    /// Constructs the `OpImageSparseSampleImplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sparse_sample_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSparseSampleImplicitLod` instruction with all operands.
    pub inline fn OpImageSparseSampleImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleExplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleDrefImplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleDrefImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_sparse_sample_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageSparseSampleDrefImplicitLod` instruction with all operands.
    pub inline fn OpImageSparseSampleDrefImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleDrefExplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleDrefExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_dref_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjImplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleProjImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sparse_sample_proj_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjImplicitLod` instruction with all operands.
    pub inline fn OpImageSparseSampleProjImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_proj_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjExplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleProjExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_proj_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjDrefImplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleProjDrefImplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_sparse_sample_proj_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjDrefImplicitLod` instruction with all operands.
    pub inline fn OpImageSparseSampleProjDrefImplicitLodFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_proj_dref_implicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseSampleProjDrefExplicitLod` instruction with the required operands.
    pub inline fn OpImageSparseSampleProjDrefExplicitLod(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_sample_proj_dref_explicit_lod = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = enums.ImageOperands.fromAny(image_operands),
        } };
    }

    /// Constructs the `OpImageSparseFetch` instruction with the required operands.
    pub inline fn OpImageSparseFetch(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sparse_fetch = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSparseFetch` instruction with all operands.
    pub inline fn OpImageSparseFetchFull(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_fetch = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseGather` instruction with the required operands.
    pub inline fn OpImageSparseGather(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype) Instruction {
        return .{ .image_sparse_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
        } };
    }

    /// Constructs the `OpImageSparseGather` instruction with all operands.
    pub inline fn OpImageSparseGatherFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseDrefGather` instruction with the required operands.
    pub inline fn OpImageSparseDrefGather(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype) Instruction {
        return .{ .image_sparse_dref_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
        } };
    }

    /// Constructs the `OpImageSparseDrefGather` instruction with all operands.
    pub inline fn OpImageSparseDrefGatherFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, d_ref: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_dref_gather = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .d_ref = builders.id(d_ref),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpImageSparseTexelsResident` instruction with the required operands.
    pub inline fn OpImageSparseTexelsResident(id_result: anytype, id_result_type: anytype, resident_code: anytype) Instruction {
        return .{ .image_sparse_texels_resident = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .resident_code = builders.id(resident_code),
        } };
    }

    /// Constructs the `OpAtomicFlagTestAndSet` instruction with the required operands.
    pub inline fn OpAtomicFlagTestAndSet(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .atomic_flag_test_and_set = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpAtomicFlagClear` instruction with the required operands.
    pub inline fn OpAtomicFlagClear(pointer: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .atomic_flag_clear = .{
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpImageSparseRead` instruction with the required operands.
    pub inline fn OpImageSparseRead(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .image_sparse_read = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpImageSparseRead` instruction with all operands.
    pub inline fn OpImageSparseReadFull(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, image_operands: anytype) Instruction {
        return .{ .image_sparse_read = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpSizeOf` instruction with the required operands.
    pub inline fn OpSizeOf(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .size_of = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpTypePipeStorage` instruction with the required operands.
    pub inline fn OpTypePipeStorage(id_result: anytype) Instruction {
        return .{ .type_pipe_storage = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConstantPipeStorage` instruction with the required operands.
    pub inline fn OpConstantPipeStorage(id_result: anytype, id_result_type: anytype, packet_size: u32, packet_alignment: u32, capacity: u32) Instruction {
        return .{ .constant_pipe_storage = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packet_size = packet_size,
            .packet_alignment = packet_alignment,
            .capacity = capacity,
        } };
    }

    /// Constructs the `OpCreatePipeFromPipeStorage` instruction with the required operands.
    pub inline fn OpCreatePipeFromPipeStorage(id_result: anytype, id_result_type: anytype, pipe_storage: anytype) Instruction {
        return .{ .create_pipe_from_pipe_storage = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pipe_storage = builders.id(pipe_storage),
        } };
    }

    /// Constructs the `OpGetKernelLocalSizeForSubgroupCount` instruction with the required operands.
    pub inline fn OpGetKernelLocalSizeForSubgroupCount(id_result: anytype, id_result_type: anytype, subgroup_count: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_local_size_for_subgroup_count = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .subgroup_count = builders.id(subgroup_count),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpGetKernelMaxNumSubgroups` instruction with the required operands.
    pub inline fn OpGetKernelMaxNumSubgroups(id_result: anytype, id_result_type: anytype, invoke: anytype, param: anytype, param_size: anytype, param_align: anytype) Instruction {
        return .{ .get_kernel_max_num_subgroups = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .invoke = builders.id(invoke),
            .param = builders.id(param),
            .param_size = builders.id(param_size),
            .param_align = builders.id(param_align),
        } };
    }

    /// Constructs the `OpTypeNamedBarrier` instruction with the required operands.
    pub inline fn OpTypeNamedBarrier(id_result: anytype) Instruction {
        return .{ .type_named_barrier = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpNamedBarrierInitialize` instruction with the required operands.
    pub inline fn OpNamedBarrierInitialize(id_result: anytype, id_result_type: anytype, subgroup_count: anytype) Instruction {
        return .{ .named_barrier_initialize = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .subgroup_count = builders.id(subgroup_count),
        } };
    }

    /// Constructs the `OpMemoryNamedBarrier` instruction with the required operands.
    pub inline fn OpMemoryNamedBarrier(named_barrier: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .memory_named_barrier = .{
            .named_barrier = builders.id(named_barrier),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpModuleProcessed` instruction with the required operands.
    pub inline fn OpModuleProcessed(process: []const u8) Instruction {
        return .{ .module_processed = .{
            .process = process,
        } };
    }

    /// Constructs the `OpExecutionModeId` instruction with the required operands.
    pub inline fn OpExecutionModeId(entry_point: anytype, mode: anytype) Instruction {
        return .{ .execution_mode_id = .{
            .entry_point = builders.id(entry_point),
            .mode = enums.ExecutionMode.fromAny(mode),
        } };
    }

    /// Constructs the `OpDecorateId` instruction with the required operands.
    pub inline fn OpDecorateId(target: anytype, decoration: anytype) Instruction {
        return .{ .decorate_id = .{
            .target = builders.id(target),
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpGroupNonUniformElect` instruction with the required operands.
    pub inline fn OpGroupNonUniformElect(id_result: anytype, id_result_type: anytype, execution: anytype) Instruction {
        return .{ .group_non_uniform_elect = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
        } };
    }

    /// Constructs the `OpGroupNonUniformAll` instruction with the required operands.
    pub inline fn OpGroupNonUniformAll(id_result: anytype, id_result_type: anytype, execution: anytype, predicate: anytype) Instruction {
        return .{ .group_non_uniform_all = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupNonUniformAny` instruction with the required operands.
    pub inline fn OpGroupNonUniformAny(id_result: anytype, id_result_type: anytype, execution: anytype, predicate: anytype) Instruction {
        return .{ .group_non_uniform_any = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupNonUniformAllEqual` instruction with the required operands.
    pub inline fn OpGroupNonUniformAllEqual(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_all_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBroadcast` instruction with the required operands.
    pub inline fn OpGroupNonUniformBroadcast(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, invocation_id: anytype) Instruction {
        return .{ .group_non_uniform_broadcast = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .invocation_id = builders.id(invocation_id),
        } };
    }

    /// Constructs the `OpGroupNonUniformBroadcastFirst` instruction with the required operands.
    pub inline fn OpGroupNonUniformBroadcastFirst(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_broadcast_first = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBallot` instruction with the required operands.
    pub inline fn OpGroupNonUniformBallot(id_result: anytype, id_result_type: anytype, execution: anytype, predicate: anytype) Instruction {
        return .{ .group_non_uniform_ballot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupNonUniformInverseBallot` instruction with the required operands.
    pub inline fn OpGroupNonUniformInverseBallot(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_inverse_ballot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBallotBitExtract` instruction with the required operands.
    pub inline fn OpGroupNonUniformBallotBitExtract(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, index: anytype) Instruction {
        return .{ .group_non_uniform_ballot_bit_extract = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpGroupNonUniformBallotBitCount` instruction with the required operands.
    pub inline fn OpGroupNonUniformBallotBitCount(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_ballot_bit_count = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBallotFindLSB` instruction with the required operands.
    pub inline fn OpGroupNonUniformBallotFindLSB(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_ballot_find_lsb = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBallotFindMSB` instruction with the required operands.
    pub inline fn OpGroupNonUniformBallotFindMSB(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_ballot_find_msb = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformShuffle` instruction with the required operands.
    pub inline fn OpGroupNonUniformShuffle(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, invocation_id: anytype) Instruction {
        return .{ .group_non_uniform_shuffle = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .invocation_id = builders.id(invocation_id),
        } };
    }

    /// Constructs the `OpGroupNonUniformShuffleXor` instruction with the required operands.
    pub inline fn OpGroupNonUniformShuffleXor(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, mask: anytype) Instruction {
        return .{ .group_non_uniform_shuffle_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .mask = builders.id(mask),
        } };
    }

    /// Constructs the `OpGroupNonUniformShuffleUp` instruction with the required operands.
    pub inline fn OpGroupNonUniformShuffleUp(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, delta: anytype) Instruction {
        return .{ .group_non_uniform_shuffle_up = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .delta = builders.id(delta),
        } };
    }

    /// Constructs the `OpGroupNonUniformShuffleDown` instruction with the required operands.
    pub inline fn OpGroupNonUniformShuffleDown(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, delta: anytype) Instruction {
        return .{ .group_non_uniform_shuffle_down = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .delta = builders.id(delta),
        } };
    }

    /// Constructs the `OpGroupNonUniformIAdd` instruction with the required operands.
    pub inline fn OpGroupNonUniformIAdd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_i_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformIAdd` instruction with all operands.
    pub inline fn OpGroupNonUniformIAddFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_i_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformFAdd` instruction with the required operands.
    pub inline fn OpGroupNonUniformFAdd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_f_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformFAdd` instruction with all operands.
    pub inline fn OpGroupNonUniformFAddFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_f_add = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformIMul` instruction with the required operands.
    pub inline fn OpGroupNonUniformIMul(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_i_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformIMul` instruction with all operands.
    pub inline fn OpGroupNonUniformIMulFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_i_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMul` instruction with the required operands.
    pub inline fn OpGroupNonUniformFMul(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_f_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMul` instruction with all operands.
    pub inline fn OpGroupNonUniformFMulFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_f_mul = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformSMin` instruction with the required operands.
    pub inline fn OpGroupNonUniformSMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_s_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformSMin` instruction with all operands.
    pub inline fn OpGroupNonUniformSMinFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_s_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformUMin` instruction with the required operands.
    pub inline fn OpGroupNonUniformUMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_u_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformUMin` instruction with all operands.
    pub inline fn OpGroupNonUniformUMinFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_u_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMin` instruction with the required operands.
    pub inline fn OpGroupNonUniformFMin(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_f_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMin` instruction with all operands.
    pub inline fn OpGroupNonUniformFMinFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_f_min = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformSMax` instruction with the required operands.
    pub inline fn OpGroupNonUniformSMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_s_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformSMax` instruction with all operands.
    pub inline fn OpGroupNonUniformSMaxFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_s_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformUMax` instruction with the required operands.
    pub inline fn OpGroupNonUniformUMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_u_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformUMax` instruction with all operands.
    pub inline fn OpGroupNonUniformUMaxFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_u_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMax` instruction with the required operands.
    pub inline fn OpGroupNonUniformFMax(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_f_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformFMax` instruction with all operands.
    pub inline fn OpGroupNonUniformFMaxFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_f_max = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseAnd` instruction with the required operands.
    pub inline fn OpGroupNonUniformBitwiseAnd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseAnd` instruction with all operands.
    pub inline fn OpGroupNonUniformBitwiseAndFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseOr` instruction with the required operands.
    pub inline fn OpGroupNonUniformBitwiseOr(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseOr` instruction with all operands.
    pub inline fn OpGroupNonUniformBitwiseOrFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseXor` instruction with the required operands.
    pub inline fn OpGroupNonUniformBitwiseXor(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformBitwiseXor` instruction with all operands.
    pub inline fn OpGroupNonUniformBitwiseXorFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_bitwise_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalAnd` instruction with the required operands.
    pub inline fn OpGroupNonUniformLogicalAnd(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_logical_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalAnd` instruction with all operands.
    pub inline fn OpGroupNonUniformLogicalAndFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_logical_and = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalOr` instruction with the required operands.
    pub inline fn OpGroupNonUniformLogicalOr(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_logical_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalOr` instruction with all operands.
    pub inline fn OpGroupNonUniformLogicalOrFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_logical_or = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalXor` instruction with the required operands.
    pub inline fn OpGroupNonUniformLogicalXor(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype) Instruction {
        return .{ .group_non_uniform_logical_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGroupNonUniformLogicalXor` instruction with all operands.
    pub inline fn OpGroupNonUniformLogicalXorFull(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, value: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_logical_xor = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .value = builders.id(value),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpGroupNonUniformQuadBroadcast` instruction with the required operands.
    pub inline fn OpGroupNonUniformQuadBroadcast(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, index: anytype) Instruction {
        return .{ .group_non_uniform_quad_broadcast = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpGroupNonUniformQuadSwap` instruction with the required operands.
    pub inline fn OpGroupNonUniformQuadSwap(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, direction: anytype) Instruction {
        return .{ .group_non_uniform_quad_swap = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .direction = builders.id(direction),
        } };
    }

    /// Constructs the `OpCopyLogical` instruction with the required operands.
    pub inline fn OpCopyLogical(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .copy_logical = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpPtrEqual` instruction with the required operands.
    pub inline fn OpPtrEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .ptr_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpPtrNotEqual` instruction with the required operands.
    pub inline fn OpPtrNotEqual(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .ptr_not_equal = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpPtrDiff` instruction with the required operands.
    pub inline fn OpPtrDiff(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .ptr_diff = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpColorAttachmentReadEXT` instruction with the required operands.
    pub inline fn OpColorAttachmentReadEXT(id_result: anytype, id_result_type: anytype, attachment: anytype) Instruction {
        return .{ .color_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .attachment = builders.id(attachment),
        } };
    }

    /// Constructs the `OpColorAttachmentReadEXT` instruction with all operands.
    pub inline fn OpColorAttachmentReadEXTFull(id_result: anytype, id_result_type: anytype, attachment: anytype, sample: anytype) Instruction {
        return .{ .color_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .attachment = builders.id(attachment),
            .sample = builders.optId(sample),
        } };
    }

    /// Constructs the `OpDepthAttachmentReadEXT` instruction with the required operands.
    pub inline fn OpDepthAttachmentReadEXT(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .depth_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpDepthAttachmentReadEXT` instruction with all operands.
    pub inline fn OpDepthAttachmentReadEXTFull(id_result: anytype, id_result_type: anytype, sample: anytype) Instruction {
        return .{ .depth_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sample = builders.optId(sample),
        } };
    }

    /// Constructs the `OpStencilAttachmentReadEXT` instruction with the required operands.
    pub inline fn OpStencilAttachmentReadEXT(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .stencil_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpStencilAttachmentReadEXT` instruction with all operands.
    pub inline fn OpStencilAttachmentReadEXTFull(id_result: anytype, id_result_type: anytype, sample: anytype) Instruction {
        return .{ .stencil_attachment_read_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sample = builders.optId(sample),
        } };
    }

    /// Constructs the `OpTypeTensorARM` instruction with the required operands.
    pub inline fn OpTypeTensorARM(id_result: anytype, element_type: anytype) Instruction {
        return .{ .type_tensor_arm = .{
            .id_result = builders.id(id_result),
            .element_type = builders.id(element_type),
        } };
    }

    /// Constructs the `OpTypeTensorARM` instruction with all operands.
    pub inline fn OpTypeTensorARMFull(id_result: anytype, element_type: anytype, rank: anytype, shape: anytype) Instruction {
        return .{ .type_tensor_arm = .{
            .id_result = builders.id(id_result),
            .element_type = builders.id(element_type),
            .rank = builders.optId(rank),
            .shape = builders.optId(shape),
        } };
    }

    /// Constructs the `OpTensorReadARM` instruction with the required operands.
    pub inline fn OpTensorReadARM(id_result: anytype, id_result_type: anytype, tensor: anytype, coordinates: anytype) Instruction {
        return .{ .tensor_read_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor = builders.id(tensor),
            .coordinates = builders.id(coordinates),
        } };
    }

    /// Constructs the `OpTensorReadARM` instruction with all operands.
    pub inline fn OpTensorReadARMFull(id_result: anytype, id_result_type: anytype, tensor: anytype, coordinates: anytype, tensor_operands: anytype) Instruction {
        return .{ .tensor_read_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor = builders.id(tensor),
            .coordinates = builders.id(coordinates),
            .tensor_operands = builders.optBit(enums.TensorOperands, tensor_operands),
        } };
    }

    /// Constructs the `OpTensorWriteARM` instruction with the required operands.
    pub inline fn OpTensorWriteARM(tensor: anytype, coordinates: anytype, object: anytype) Instruction {
        return .{ .tensor_write_arm = .{
            .tensor = builders.id(tensor),
            .coordinates = builders.id(coordinates),
            .object = builders.id(object),
        } };
    }

    /// Constructs the `OpTensorWriteARM` instruction with all operands.
    pub inline fn OpTensorWriteARMFull(tensor: anytype, coordinates: anytype, object: anytype, tensor_operands: anytype) Instruction {
        return .{ .tensor_write_arm = .{
            .tensor = builders.id(tensor),
            .coordinates = builders.id(coordinates),
            .object = builders.id(object),
            .tensor_operands = builders.optBit(enums.TensorOperands, tensor_operands),
        } };
    }

    /// Constructs the `OpTensorQuerySizeARM` instruction with the required operands.
    pub inline fn OpTensorQuerySizeARM(id_result: anytype, id_result_type: anytype, tensor: anytype, dimension: anytype) Instruction {
        return .{ .tensor_query_size_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor = builders.id(tensor),
            .dimension = builders.id(dimension),
        } };
    }

    /// Constructs the `OpGraphConstantARM` instruction with the required operands.
    pub inline fn OpGraphConstantARM(id_result: anytype, id_result_type: anytype, graph_constant_id: u32) Instruction {
        return .{ .graph_constant_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .graph_constant_id = graph_constant_id,
        } };
    }

    /// Constructs the `OpGraphEntryPointARM` instruction with the required operands.
    pub inline fn OpGraphEntryPointARM(graph: anytype, name: []const u8) Instruction {
        return .{ .graph_entry_point_arm = .{
            .graph = builders.id(graph),
            .name = name,
        } };
    }

    /// Constructs the `OpGraphEntryPointARM` instruction with all operands.
    pub inline fn OpGraphEntryPointARMFull(graph: anytype, name: []const u8, interface: anytype) Instruction {
        return .{ .graph_entry_point_arm = .{
            .graph = builders.id(graph),
            .name = name,
            .interface = builders.idSlice(interface),
        } };
    }

    /// Constructs the `OpGraphARM` instruction with the required operands.
    pub inline fn OpGraphARM(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .graph_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpGraphInputARM` instruction with the required operands.
    pub inline fn OpGraphInputARM(id_result: anytype, id_result_type: anytype, input_index: anytype) Instruction {
        return .{ .graph_input_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input_index = builders.id(input_index),
        } };
    }

    /// Constructs the `OpGraphInputARM` instruction with all operands.
    pub inline fn OpGraphInputARMFull(id_result: anytype, id_result_type: anytype, input_index: anytype, element_index: anytype) Instruction {
        return .{ .graph_input_arm = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input_index = builders.id(input_index),
            .element_index = builders.idSlice(element_index),
        } };
    }

    /// Constructs the `OpGraphSetOutputARM` instruction with the required operands.
    pub inline fn OpGraphSetOutputARM(value: anytype, output_index: anytype) Instruction {
        return .{ .graph_set_output_arm = .{
            .value = builders.id(value),
            .output_index = builders.id(output_index),
        } };
    }

    /// Constructs the `OpGraphSetOutputARM` instruction with all operands.
    pub inline fn OpGraphSetOutputARMFull(value: anytype, output_index: anytype, element_index: anytype) Instruction {
        return .{ .graph_set_output_arm = .{
            .value = builders.id(value),
            .output_index = builders.id(output_index),
            .element_index = builders.idSlice(element_index),
        } };
    }

    /// Constructs the `OpTypeGraphARM` instruction with the required operands.
    pub inline fn OpTypeGraphARM(id_result: anytype, num_inputs: u32) Instruction {
        return .{ .type_graph_arm = .{
            .id_result = builders.id(id_result),
            .num_inputs = num_inputs,
        } };
    }

    /// Constructs the `OpTypeGraphARM` instruction with all operands.
    pub inline fn OpTypeGraphARMFull(id_result: anytype, num_inputs: u32, in_out_types: anytype) Instruction {
        return .{ .type_graph_arm = .{
            .id_result = builders.id(id_result),
            .num_inputs = num_inputs,
            .in_out_types = builders.idSlice(in_out_types),
        } };
    }

    /// Constructs the `OpBitcastExtractEXT` instruction with the required operands.
    pub inline fn OpBitcastExtractEXT(id_result: anytype, id_result_type: anytype, base: anytype, offset: anytype) Instruction {
        return .{ .bitcast_extract_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .offset = builders.id(offset),
        } };
    }

    /// Constructs the `OpTypeUntypedPointerKHR` instruction with the required operands.
    pub inline fn OpTypeUntypedPointerKHR(id_result: anytype, storage_class: enums.StorageClass) Instruction {
        return .{ .type_untyped_pointer_khr = .{
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
        } };
    }

    /// Constructs the `OpUntypedVariableKHR` instruction with the required operands.
    pub inline fn OpUntypedVariableKHR(id_result: anytype, id_result_type: anytype, storage_class: enums.StorageClass) Instruction {
        return .{ .untyped_variable_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
        } };
    }

    /// Constructs the `OpUntypedVariableKHR` instruction with all operands.
    pub inline fn OpUntypedVariableKHRFull(id_result: anytype, id_result_type: anytype, storage_class: enums.StorageClass, data_type: anytype, initializer: anytype) Instruction {
        return .{ .untyped_variable_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
            .data_type = builders.optId(data_type),
            .initializer = builders.optId(initializer),
        } };
    }

    /// Constructs the `OpUntypedAccessChainKHR` instruction with the required operands.
    pub inline fn OpUntypedAccessChainKHR(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype) Instruction {
        return .{ .untyped_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpUntypedAccessChainKHR` instruction with all operands.
    pub inline fn OpUntypedAccessChainKHRFull(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, indexes: anytype) Instruction {
        return .{ .untyped_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpUntypedInBoundsAccessChainKHR` instruction with the required operands.
    pub inline fn OpUntypedInBoundsAccessChainKHR(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype) Instruction {
        return .{ .untyped_in_bounds_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
        } };
    }

    /// Constructs the `OpUntypedInBoundsAccessChainKHR` instruction with all operands.
    pub inline fn OpUntypedInBoundsAccessChainKHRFull(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, indexes: anytype) Instruction {
        return .{ .untyped_in_bounds_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpSubgroupBallotKHR` instruction with the required operands.
    pub inline fn OpSubgroupBallotKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .subgroup_ballot_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpSubgroupFirstInvocationKHR` instruction with the required operands.
    pub inline fn OpSubgroupFirstInvocationKHR(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .subgroup_first_invocation_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpUntypedPtrAccessChainKHR` instruction with the required operands.
    pub inline fn OpUntypedPtrAccessChainKHR(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, element: anytype) Instruction {
        return .{ .untyped_ptr_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .element = builders.id(element),
        } };
    }

    /// Constructs the `OpUntypedPtrAccessChainKHR` instruction with all operands.
    pub inline fn OpUntypedPtrAccessChainKHRFull(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, element: anytype, indexes: anytype) Instruction {
        return .{ .untyped_ptr_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .element = builders.id(element),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpUntypedInBoundsPtrAccessChainKHR` instruction with the required operands.
    pub inline fn OpUntypedInBoundsPtrAccessChainKHR(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, element: anytype) Instruction {
        return .{ .untyped_in_bounds_ptr_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .element = builders.id(element),
        } };
    }

    /// Constructs the `OpUntypedInBoundsPtrAccessChainKHR` instruction with all operands.
    pub inline fn OpUntypedInBoundsPtrAccessChainKHRFull(id_result: anytype, id_result_type: anytype, base_type: anytype, base: anytype, element: anytype, indexes: anytype) Instruction {
        return .{ .untyped_in_bounds_ptr_access_chain_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base_type = builders.id(base_type),
            .base = builders.id(base),
            .element = builders.id(element),
            .indexes = builders.idSlice(indexes),
        } };
    }

    /// Constructs the `OpUntypedArrayLengthKHR` instruction with the required operands.
    pub inline fn OpUntypedArrayLengthKHR(id_result: anytype, id_result_type: anytype, structure: anytype, pointer: anytype, array_member: u32) Instruction {
        return .{ .untyped_array_length_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .structure = builders.id(structure),
            .pointer = builders.id(pointer),
            .array_member = array_member,
        } };
    }

    /// Constructs the `OpUntypedPrefetchKHR` instruction with the required operands.
    pub inline fn OpUntypedPrefetchKHR(pointer_type: anytype, num_bytes: anytype) Instruction {
        return .{ .untyped_prefetch_khr = .{
            .pointer_type = builders.id(pointer_type),
            .num_bytes = builders.id(num_bytes),
        } };
    }

    /// Constructs the `OpUntypedPrefetchKHR` instruction with all operands.
    pub inline fn OpUntypedPrefetchKHRFull(pointer_type: anytype, num_bytes: anytype, rw: anytype, locality: anytype, cache_type: anytype) Instruction {
        return .{ .untyped_prefetch_khr = .{
            .pointer_type = builders.id(pointer_type),
            .num_bytes = builders.id(num_bytes),
            .rw = builders.optId(rw),
            .locality = builders.optId(locality),
            .cache_type = builders.optId(cache_type),
        } };
    }

    /// Constructs the `OpFmaKHR` instruction with the required operands.
    pub inline fn OpFmaKHR(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype, operand_3: anytype) Instruction {
        return .{ .fma_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
            .operand_3 = builders.id(operand_3),
        } };
    }

    /// Constructs the `OpSubgroupAllKHR` instruction with the required operands.
    pub inline fn OpSubgroupAllKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .subgroup_all_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpSubgroupAnyKHR` instruction with the required operands.
    pub inline fn OpSubgroupAnyKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .subgroup_any_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpSubgroupAllEqualKHR` instruction with the required operands.
    pub inline fn OpSubgroupAllEqualKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .subgroup_all_equal_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupNonUniformRotateKHR` instruction with the required operands.
    pub inline fn OpGroupNonUniformRotateKHR(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, delta: anytype) Instruction {
        return .{ .group_non_uniform_rotate_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .delta = builders.id(delta),
        } };
    }

    /// Constructs the `OpGroupNonUniformRotateKHR` instruction with all operands.
    pub inline fn OpGroupNonUniformRotateKHRFull(id_result: anytype, id_result_type: anytype, execution: anytype, value: anytype, delta: anytype, cluster_size: anytype) Instruction {
        return .{ .group_non_uniform_rotate_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .value = builders.id(value),
            .delta = builders.id(delta),
            .cluster_size = builders.optId(cluster_size),
        } };
    }

    /// Constructs the `OpSubgroupReadInvocationKHR` instruction with the required operands.
    pub inline fn OpSubgroupReadInvocationKHR(id_result: anytype, id_result_type: anytype, value: anytype, index: anytype) Instruction {
        return .{ .subgroup_read_invocation_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpExtInstWithForwardRefsKHR` instruction with the required operands.
    pub inline fn OpExtInstWithForwardRefsKHR(id_result: anytype, id_result_type: anytype, set: anytype, instruction: u32) Instruction {
        return .{ .ext_inst_with_forward_refs_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .set = builders.id(set),
            .instruction = instruction,
        } };
    }

    /// Constructs the `OpExtInstWithForwardRefsKHR` instruction with all operands.
    pub inline fn OpExtInstWithForwardRefsKHRFull(id_result: anytype, id_result_type: anytype, set: anytype, instruction: u32, operand_1_operand_2: anytype) Instruction {
        return .{ .ext_inst_with_forward_refs_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .set = builders.id(set),
            .instruction = instruction,
            .operand_1_operand_2 = builders.idSlice(operand_1_operand_2),
        } };
    }

    /// Constructs the `OpUntypedGroupAsyncCopyKHR` instruction with the required operands.
    pub inline fn OpUntypedGroupAsyncCopyKHR(id_result: anytype, id_result_type: anytype, execution: anytype, destination: anytype, source: anytype, element_num_bytes: anytype, num_elements: anytype, stride: anytype, event: anytype) Instruction {
        return .{ .untyped_group_async_copy_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .destination = builders.id(destination),
            .source = builders.id(source),
            .element_num_bytes = builders.id(element_num_bytes),
            .num_elements = builders.id(num_elements),
            .stride = builders.id(stride),
            .event = builders.id(event),
        } };
    }

    /// Constructs the `OpUntypedGroupAsyncCopyKHR` instruction with all operands.
    pub inline fn OpUntypedGroupAsyncCopyKHRFull(id_result: anytype, id_result_type: anytype, execution: anytype, destination: anytype, source: anytype, element_num_bytes: anytype, num_elements: anytype, stride: anytype, event: anytype, destination_memory_operands: anytype, source_memory_operands: anytype) Instruction {
        return .{ .untyped_group_async_copy_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .destination = builders.id(destination),
            .source = builders.id(source),
            .element_num_bytes = builders.id(element_num_bytes),
            .num_elements = builders.id(num_elements),
            .stride = builders.id(stride),
            .event = builders.id(event),
            .destination_memory_operands = builders.optBit(enums.MemoryAccess, destination_memory_operands),
            .source_memory_operands = builders.optBit(enums.MemoryAccess, source_memory_operands),
        } };
    }

    /// Constructs the `OpTraceRayKHR` instruction with the required operands.
    pub inline fn OpTraceRayKHR(accel: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, payload: anytype) Instruction {
        return .{ .trace_ray_khr = .{
            .accel = builders.id(accel),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpExecuteCallableKHR` instruction with the required operands.
    pub inline fn OpExecuteCallableKHR(sbt_index: anytype, callable_data: anytype) Instruction {
        return .{ .execute_callable_khr = .{
            .sbt_index = builders.id(sbt_index),
            .callable_data = builders.id(callable_data),
        } };
    }

    /// Constructs the `OpConvertUToAccelerationStructureKHR` instruction with the required operands.
    pub inline fn OpConvertUToAccelerationStructureKHR(id_result: anytype, id_result_type: anytype, accel: anytype) Instruction {
        return .{ .convert_u_to_acceleration_structure_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .accel = builders.id(accel),
        } };
    }

    /// Constructs the `OpSDot` instruction with the required operands.
    pub inline fn OpSDot(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .s_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpSDot` instruction with all operands.
    pub inline fn OpSDotFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .s_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpUDot` instruction with the required operands.
    pub inline fn OpUDot(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .u_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpUDot` instruction with all operands.
    pub inline fn OpUDotFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .u_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpSUDot` instruction with the required operands.
    pub inline fn OpSUDot(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype) Instruction {
        return .{ .su_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
        } };
    }

    /// Constructs the `OpSUDot` instruction with all operands.
    pub inline fn OpSUDotFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .su_dot = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpSDotAccSat` instruction with the required operands.
    pub inline fn OpSDotAccSat(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .s_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }

    /// Constructs the `OpSDotAccSat` instruction with all operands.
    pub inline fn OpSDotAccSatFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .s_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpUDotAccSat` instruction with the required operands.
    pub inline fn OpUDotAccSat(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .u_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }

    /// Constructs the `OpUDotAccSat` instruction with all operands.
    pub inline fn OpUDotAccSatFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .u_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpSUDotAccSat` instruction with the required operands.
    pub inline fn OpSUDotAccSat(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .su_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }

    /// Constructs the `OpSUDotAccSat` instruction with all operands.
    pub inline fn OpSUDotAccSatFull(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype, packed_vector_format: ?enums.PackedVectorFormat) Instruction {
        return .{ .su_dot_acc_sat = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
            .packed_vector_format = packed_vector_format,
        } };
    }

    /// Constructs the `OpTypeCooperativeMatrixKHR` instruction with the required operands.
    pub inline fn OpTypeCooperativeMatrixKHR(id_result: anytype, component_type: anytype, scope: anytype, rows: anytype, columns: anytype, use: anytype) Instruction {
        return .{ .type_cooperative_matrix_khr = .{
            .id_result = builders.id(id_result),
            .component_type = builders.id(component_type),
            .scope = builders.id(scope),
            .rows = builders.id(rows),
            .columns = builders.id(columns),
            .use = builders.id(use),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLoadKHR` instruction with the required operands.
    pub inline fn OpCooperativeMatrixLoadKHR(id_result: anytype, id_result_type: anytype, pointer: anytype, memory_layout: anytype) Instruction {
        return .{ .cooperative_matrix_load_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory_layout = builders.id(memory_layout),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLoadKHR` instruction with all operands.
    pub inline fn OpCooperativeMatrixLoadKHRFull(id_result: anytype, id_result_type: anytype, pointer: anytype, memory_layout: anytype, stride: anytype, memory_operand: anytype) Instruction {
        return .{ .cooperative_matrix_load_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory_layout = builders.id(memory_layout),
            .stride = builders.optId(stride),
            .memory_operand = builders.optBit(enums.MemoryAccess, memory_operand),
        } };
    }

    /// Constructs the `OpCooperativeMatrixStoreKHR` instruction with the required operands.
    pub inline fn OpCooperativeMatrixStoreKHR(pointer: anytype, object: anytype, memory_layout: anytype) Instruction {
        return .{ .cooperative_matrix_store_khr = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .memory_layout = builders.id(memory_layout),
        } };
    }

    /// Constructs the `OpCooperativeMatrixStoreKHR` instruction with all operands.
    pub inline fn OpCooperativeMatrixStoreKHRFull(pointer: anytype, object: anytype, memory_layout: anytype, stride: anytype, memory_operand: anytype) Instruction {
        return .{ .cooperative_matrix_store_khr = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .memory_layout = builders.id(memory_layout),
            .stride = builders.optId(stride),
            .memory_operand = builders.optBit(enums.MemoryAccess, memory_operand),
        } };
    }

    /// Constructs the `OpCooperativeMatrixMulAddKHR` instruction with the required operands.
    pub inline fn OpCooperativeMatrixMulAddKHR(id_result: anytype, id_result_type: anytype, a: anytype, b: anytype, c: anytype) Instruction {
        return .{ .cooperative_matrix_mul_add_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .b = builders.id(b),
            .c = builders.id(c),
        } };
    }

    /// Constructs the `OpCooperativeMatrixMulAddKHR` instruction with all operands.
    pub inline fn OpCooperativeMatrixMulAddKHRFull(id_result: anytype, id_result_type: anytype, a: anytype, b: anytype, c: anytype, cooperative_matrix_operands: anytype) Instruction {
        return .{ .cooperative_matrix_mul_add_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .b = builders.id(b),
            .c = builders.id(c),
            .cooperative_matrix_operands = builders.optBit(enums.CooperativeMatrixOperands, cooperative_matrix_operands),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLengthKHR` instruction with the required operands.
    pub inline fn OpCooperativeMatrixLengthKHR(id_result: anytype, id_result_type: anytype, type_: anytype) Instruction {
        return .{ .cooperative_matrix_length_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .type_ = builders.id(type_),
        } };
    }

    /// Constructs the `OpConstantCompositeReplicateEXT` instruction with the required operands.
    pub inline fn OpConstantCompositeReplicateEXT(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .constant_composite_replicate_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpSpecConstantCompositeReplicateEXT` instruction with the required operands.
    pub inline fn OpSpecConstantCompositeReplicateEXT(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .spec_constant_composite_replicate_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpCompositeConstructReplicateEXT` instruction with the required operands.
    pub inline fn OpCompositeConstructReplicateEXT(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .composite_construct_replicate_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpTypeRayQueryKHR` instruction with the required operands.
    pub inline fn OpTypeRayQueryKHR(id_result: anytype) Instruction {
        return .{ .type_ray_query_khr = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpRayQueryInitializeKHR` instruction with the required operands.
    pub inline fn OpRayQueryInitializeKHR(ray_query: anytype, accel: anytype, ray_flags: anytype, cull_mask: anytype, ray_origin: anytype, ray_t_min: anytype, ray_direction: anytype, ray_t_max: anytype) Instruction {
        return .{ .ray_query_initialize_khr = .{
            .ray_query = builders.id(ray_query),
            .accel = builders.id(accel),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .ray_origin = builders.id(ray_origin),
            .ray_t_min = builders.id(ray_t_min),
            .ray_direction = builders.id(ray_direction),
            .ray_t_max = builders.id(ray_t_max),
        } };
    }

    /// Constructs the `OpRayQueryTerminateKHR` instruction with the required operands.
    pub inline fn OpRayQueryTerminateKHR(ray_query: anytype) Instruction {
        return .{ .ray_query_terminate_khr = .{
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGenerateIntersectionKHR` instruction with the required operands.
    pub inline fn OpRayQueryGenerateIntersectionKHR(ray_query: anytype, hit_t: anytype) Instruction {
        return .{ .ray_query_generate_intersection_khr = .{
            .ray_query = builders.id(ray_query),
            .hit_t = builders.id(hit_t),
        } };
    }

    /// Constructs the `OpRayQueryConfirmIntersectionKHR` instruction with the required operands.
    pub inline fn OpRayQueryConfirmIntersectionKHR(ray_query: anytype) Instruction {
        return .{ .ray_query_confirm_intersection_khr = .{
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryProceedKHR` instruction with the required operands.
    pub inline fn OpRayQueryProceedKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_proceed_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionTypeKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionTypeKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_type_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpImageSampleWeightedQCOM` instruction with the required operands.
    pub inline fn OpImageSampleWeightedQCOM(id_result: anytype, id_result_type: anytype, texture: anytype, coordinates: anytype, weights: anytype) Instruction {
        return .{ .image_sample_weighted_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .texture = builders.id(texture),
            .coordinates = builders.id(coordinates),
            .weights = builders.id(weights),
        } };
    }

    /// Constructs the `OpImageBoxFilterQCOM` instruction with the required operands.
    pub inline fn OpImageBoxFilterQCOM(id_result: anytype, id_result_type: anytype, texture: anytype, coordinates: anytype, box_size: anytype) Instruction {
        return .{ .image_box_filter_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .texture = builders.id(texture),
            .coordinates = builders.id(coordinates),
            .box_size = builders.id(box_size),
        } };
    }

    /// Constructs the `OpImageBlockMatchSSDQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchSSDQCOM(id_result: anytype, id_result_type: anytype, target: anytype, target_coordinates: anytype, reference: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_ssdqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target = builders.id(target),
            .target_coordinates = builders.id(target_coordinates),
            .reference = builders.id(reference),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpImageBlockMatchSADQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchSADQCOM(id_result: anytype, id_result_type: anytype, target: anytype, target_coordinates: anytype, reference: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_sadqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target = builders.id(target),
            .target_coordinates = builders.id(target_coordinates),
            .reference = builders.id(reference),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpBitCastArrayQCOM` instruction with the required operands.
    pub inline fn OpBitCastArrayQCOM(id_result: anytype, id_result_type: anytype, source_array: anytype) Instruction {
        return .{ .bit_cast_array_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .source_array = builders.id(source_array),
        } };
    }

    /// Constructs the `OpImageBlockMatchWindowSSDQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchWindowSSDQCOM(id_result: anytype, id_result_type: anytype, target_sampled_image: anytype, target_coordinates: anytype, reference_sampled_image: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_window_ssdqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target_sampled_image = builders.id(target_sampled_image),
            .target_coordinates = builders.id(target_coordinates),
            .reference_sampled_image = builders.id(reference_sampled_image),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpImageBlockMatchWindowSADQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchWindowSADQCOM(id_result: anytype, id_result_type: anytype, target_sampled_image: anytype, target_coordinates: anytype, reference_sampled_image: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_window_sadqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target_sampled_image = builders.id(target_sampled_image),
            .target_coordinates = builders.id(target_coordinates),
            .reference_sampled_image = builders.id(reference_sampled_image),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpImageBlockMatchGatherSSDQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchGatherSSDQCOM(id_result: anytype, id_result_type: anytype, target_sampled_image: anytype, target_coordinates: anytype, reference_sampled_image: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_gather_ssdqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target_sampled_image = builders.id(target_sampled_image),
            .target_coordinates = builders.id(target_coordinates),
            .reference_sampled_image = builders.id(reference_sampled_image),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpImageBlockMatchGatherSADQCOM` instruction with the required operands.
    pub inline fn OpImageBlockMatchGatherSADQCOM(id_result: anytype, id_result_type: anytype, target_sampled_image: anytype, target_coordinates: anytype, reference_sampled_image: anytype, reference_coordinates: anytype, block_size: anytype) Instruction {
        return .{ .image_block_match_gather_sadqcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target_sampled_image = builders.id(target_sampled_image),
            .target_coordinates = builders.id(target_coordinates),
            .reference_sampled_image = builders.id(reference_sampled_image),
            .reference_coordinates = builders.id(reference_coordinates),
            .block_size = builders.id(block_size),
        } };
    }

    /// Constructs the `OpBFloat16MulAddQCOM` instruction with the required operands.
    pub inline fn OpBFloat16MulAddQCOM(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype, operand_3: anytype) Instruction {
        return .{ .b_float16_mul_add_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
            .operand_3 = builders.id(operand_3),
        } };
    }

    /// Constructs the `OpImageVectorReadQCOM` instruction with the required operands.
    pub inline fn OpImageVectorReadQCOM(id_result: anytype, id_result_type: anytype, texture_sampled_image: anytype, coordinate: anytype, component_id: anytype, shape: enums.AccessShape) Instruction {
        return .{ .image_vector_read_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .texture_sampled_image = builders.id(texture_sampled_image),
            .coordinate = builders.id(coordinate),
            .component_id = builders.id(component_id),
            .shape = shape,
        } };
    }

    /// Constructs the `OpImageVectorWriteQCOM` instruction with the required operands.
    pub inline fn OpImageVectorWriteQCOM(image: anytype, coordinate: anytype, shape: enums.AccessShape, format: enums.ImageFormat, value_0: anytype, value_1: anytype) Instruction {
        return .{ .image_vector_write_qcom = .{
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .shape = shape,
            .format = format,
            .value_0 = builders.id(value_0),
            .value_1 = builders.id(value_1),
        } };
    }

    /// Constructs the `OpCompositeConstructCoopMatQCOM` instruction with the required operands.
    pub inline fn OpCompositeConstructCoopMatQCOM(id_result: anytype, id_result_type: anytype, source_array: anytype) Instruction {
        return .{ .composite_construct_coop_mat_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .source_array = builders.id(source_array),
        } };
    }

    /// Constructs the `OpCompositeExtractCoopMatQCOM` instruction with the required operands.
    pub inline fn OpCompositeExtractCoopMatQCOM(id_result: anytype, id_result_type: anytype, source_cooperative_matrix: anytype) Instruction {
        return .{ .composite_extract_coop_mat_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .source_cooperative_matrix = builders.id(source_cooperative_matrix),
        } };
    }

    /// Constructs the `OpExtractSubArrayQCOM` instruction with the required operands.
    pub inline fn OpExtractSubArrayQCOM(id_result: anytype, id_result_type: anytype, source_array: anytype, index: anytype) Instruction {
        return .{ .extract_sub_array_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .source_array = builders.id(source_array),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpImageGatherQCOM` instruction with the required operands.
    pub inline fn OpImageGatherQCOM(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype, mode: anytype) Instruction {
        return .{ .image_gather_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
            .mode = builders.id(mode),
        } };
    }

    /// Constructs the `OpImageGatherQCOM` instruction with all operands.
    pub inline fn OpImageGatherQCOMFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, component: anytype, mode: anytype, image_operands: anytype) Instruction {
        return .{ .image_gather_qcom = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .component = builders.id(component),
            .mode = builders.id(mode),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpGroupIAddNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupIAddNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_i_add_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFAddNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupFAddNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_add_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFMinNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupFMinNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_min_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupUMinNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupUMinNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_u_min_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupSMinNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupSMinNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_s_min_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFMaxNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupFMaxNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_max_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupUMaxNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupUMaxNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_u_max_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupSMaxNonUniformAMD` instruction with the required operands.
    pub inline fn OpGroupSMaxNonUniformAMD(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_s_max_non_uniform_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpFragmentMaskFetchAMD` instruction with the required operands.
    pub inline fn OpFragmentMaskFetchAMD(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .fragment_mask_fetch_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpFragmentFetchAMD` instruction with the required operands.
    pub inline fn OpFragmentFetchAMD(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, fragment_index: anytype) Instruction {
        return .{ .fragment_fetch_amd = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .fragment_index = builders.id(fragment_index),
        } };
    }

    /// Constructs the `OpReadClockKHR` instruction with the required operands.
    pub inline fn OpReadClockKHR(id_result: anytype, id_result_type: anytype, scope: anytype) Instruction {
        return .{ .read_clock_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .scope = builders.id(scope),
        } };
    }

    /// Constructs the `OpAllocateNodePayloadsAMDX` instruction with the required operands.
    pub inline fn OpAllocateNodePayloadsAMDX(id_result: anytype, id_result_type: anytype, visibility: anytype, payload_count: anytype, node_index: anytype) Instruction {
        return .{ .allocate_node_payloads_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .visibility = builders.id(visibility),
            .payload_count = builders.id(payload_count),
            .node_index = builders.id(node_index),
        } };
    }

    /// Constructs the `OpEnqueueNodePayloadsAMDX` instruction with the required operands.
    pub inline fn OpEnqueueNodePayloadsAMDX(payload_array: anytype) Instruction {
        return .{ .enqueue_node_payloads_amdx = .{
            .payload_array = builders.id(payload_array),
        } };
    }

    /// Constructs the `OpTypeNodePayloadArrayAMDX` instruction with the required operands.
    pub inline fn OpTypeNodePayloadArrayAMDX(id_result: anytype, payload_type: anytype) Instruction {
        return .{ .type_node_payload_array_amdx = .{
            .id_result = builders.id(id_result),
            .payload_type = builders.id(payload_type),
        } };
    }

    /// Constructs the `OpFinishWritingNodePayloadAMDX` instruction with the required operands.
    pub inline fn OpFinishWritingNodePayloadAMDX(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .finish_writing_node_payload_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpNodePayloadArrayLengthAMDX` instruction with the required operands.
    pub inline fn OpNodePayloadArrayLengthAMDX(id_result: anytype, id_result_type: anytype, payload_array: anytype) Instruction {
        return .{ .node_payload_array_length_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload_array = builders.id(payload_array),
        } };
    }

    /// Constructs the `OpIsNodePayloadValidAMDX` instruction with the required operands.
    pub inline fn OpIsNodePayloadValidAMDX(id_result: anytype, id_result_type: anytype, payload_type: anytype, node_index: anytype) Instruction {
        return .{ .is_node_payload_valid_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload_type = builders.id(payload_type),
            .node_index = builders.id(node_index),
        } };
    }

    /// Constructs the `OpConstantStringAMDX` instruction with the required operands.
    pub inline fn OpConstantStringAMDX(id_result: anytype, literal_string: []const u8) Instruction {
        return .{ .constant_string_amdx = .{
            .id_result = builders.id(id_result),
            .literal_string = literal_string,
        } };
    }

    /// Constructs the `OpSpecConstantStringAMDX` instruction with the required operands.
    pub inline fn OpSpecConstantStringAMDX(id_result: anytype, literal_string: []const u8) Instruction {
        return .{ .spec_constant_string_amdx = .{
            .id_result = builders.id(id_result),
            .literal_string = literal_string,
        } };
    }

    /// Constructs the `OpGroupNonUniformQuadAllKHR` instruction with the required operands.
    pub inline fn OpGroupNonUniformQuadAllKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .group_non_uniform_quad_all_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpGroupNonUniformQuadAnyKHR` instruction with the required operands.
    pub inline fn OpGroupNonUniformQuadAnyKHR(id_result: anytype, id_result_type: anytype, predicate: anytype) Instruction {
        return .{ .group_non_uniform_quad_any_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpTypeBufferEXT` instruction with the required operands.
    pub inline fn OpTypeBufferEXT(id_result: anytype, storage_class: enums.StorageClass) Instruction {
        return .{ .type_buffer_ext = .{
            .id_result = builders.id(id_result),
            .storage_class = storage_class,
        } };
    }

    /// Constructs the `OpBufferPointerEXT` instruction with the required operands.
    pub inline fn OpBufferPointerEXT(id_result: anytype, id_result_type: anytype, buffer: anytype) Instruction {
        return .{ .buffer_pointer_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .buffer = builders.id(buffer),
        } };
    }

    /// Constructs the `OpAbortKHR` instruction with the required operands.
    pub inline fn OpAbortKHR(message_type: anytype, message: anytype) Instruction {
        return .{ .abort_khr = .{
            .message_type = builders.id(message_type),
            .message = builders.id(message),
        } };
    }

    /// Constructs the `OpUntypedImageTexelPointerEXT` instruction with the required operands.
    pub inline fn OpUntypedImageTexelPointerEXT(id_result: anytype, id_result_type: anytype, image_type: anytype, image: anytype, coordinate: anytype, sample: anytype) Instruction {
        return .{ .untyped_image_texel_pointer_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image_type = builders.id(image_type),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .sample = builders.id(sample),
        } };
    }

    /// Constructs the `OpMemberDecorateIdEXT` instruction with the required operands.
    pub inline fn OpMemberDecorateIdEXT(structure_type: anytype, member: u32, decoration: anytype) Instruction {
        return .{ .member_decorate_id_ext = .{
            .structure_type = builders.id(structure_type),
            .member = member,
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpConstantSizeOfEXT` instruction with the required operands.
    pub inline fn OpConstantSizeOfEXT(id_result: anytype, id_result_type: anytype, type_: anytype) Instruction {
        return .{ .constant_size_of_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .type_ = builders.id(type_),
        } };
    }

    /// Constructs the `OpConstantDataKHR` instruction with the required operands.
    pub inline fn OpConstantDataKHR(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .constant_data_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConstantDataKHR` instruction with all operands.
    pub inline fn OpConstantDataKHRFull(id_result: anytype, id_result_type: anytype, data: anytype) Instruction {
        return .{ .constant_data_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .data = builders.u32Slice(data),
        } };
    }

    /// Constructs the `OpSpecConstantDataKHR` instruction with the required operands.
    pub inline fn OpSpecConstantDataKHR(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .spec_constant_data_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstantDataKHR` instruction with all operands.
    pub inline fn OpSpecConstantDataKHRFull(id_result: anytype, id_result_type: anytype, data: anytype) Instruction {
        return .{ .spec_constant_data_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .data = builders.u32Slice(data),
        } };
    }

    /// Constructs the `OpPoisonKHR` instruction with the required operands.
    pub inline fn OpPoisonKHR(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .poison_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpFreezeKHR` instruction with the required operands.
    pub inline fn OpFreezeKHR(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .freeze_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpGetInstanceCustomIndexAtLevelAMDX` instruction with the required operands.
    pub inline fn OpGetInstanceCustomIndexAtLevelAMDX(id_result: anytype, id_result_type: anytype, level: anytype) Instruction {
        return .{ .get_instance_custom_index_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpGetInstanceIdAtLevelAMDX` instruction with the required operands.
    pub inline fn OpGetInstanceIdAtLevelAMDX(id_result: anytype, id_result_type: anytype, level: anytype) Instruction {
        return .{ .get_instance_id_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpGetObjectToWorldAtLevelAMDX` instruction with the required operands.
    pub inline fn OpGetObjectToWorldAtLevelAMDX(id_result: anytype, id_result_type: anytype, level: anytype) Instruction {
        return .{ .get_object_to_world_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpGetWorldToObjectAtLevelAMDX` instruction with the required operands.
    pub inline fn OpGetWorldToObjectAtLevelAMDX(id_result: anytype, id_result_type: anytype, level: anytype) Instruction {
        return .{ .get_world_to_object_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceLevelAMDX` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceLevelAMDX(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceCustomIndexAtLevelAMDX` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceCustomIndexAtLevelAMDX(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype, level: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_custom_index_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceIdAtLevelAMDX` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceIdAtLevelAMDX(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype, level: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_id_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionObjectToWorldAtLevelAMDX` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionObjectToWorldAtLevelAMDX(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype, level: anytype) Instruction {
        return .{ .ray_query_get_intersection_object_to_world_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionWorldToObjectAtLevelAMDX` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionWorldToObjectAtLevelAMDX(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype, level: anytype) Instruction {
        return .{ .ray_query_get_intersection_world_to_object_at_level_amdx = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
            .level = builders.id(level),
        } };
    }

    /// Constructs the `OpHitObjectRecordHitMotionNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordHitMotionNV(hit_object: anytype, acceleration_structure: anytype, instance_id: anytype, primitive_id: anytype, geometry_index: anytype, hit_kind: anytype, sbt_record_offset: anytype, sbt_record_stride: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, current_time: anytype, hit_object_attributes: anytype) Instruction {
        return .{ .hit_object_record_hit_motion_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .instance_id = builders.id(instance_id),
            .primitive_id = builders.id(primitive_id),
            .geometry_index = builders.id(geometry_index),
            .hit_kind = builders.id(hit_kind),
            .sbt_record_offset = builders.id(sbt_record_offset),
            .sbt_record_stride = builders.id(sbt_record_stride),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .current_time = builders.id(current_time),
            .hit_object_attributes = builders.id(hit_object_attributes),
        } };
    }

    /// Constructs the `OpHitObjectRecordHitWithIndexMotionNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordHitWithIndexMotionNV(hit_object: anytype, acceleration_structure: anytype, instance_id: anytype, primitive_id: anytype, geometry_index: anytype, hit_kind: anytype, sbt_record_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, current_time: anytype, hit_object_attributes: anytype) Instruction {
        return .{ .hit_object_record_hit_with_index_motion_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .instance_id = builders.id(instance_id),
            .primitive_id = builders.id(primitive_id),
            .geometry_index = builders.id(geometry_index),
            .hit_kind = builders.id(hit_kind),
            .sbt_record_index = builders.id(sbt_record_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .current_time = builders.id(current_time),
            .hit_object_attributes = builders.id(hit_object_attributes),
        } };
    }

    /// Constructs the `OpHitObjectRecordMissMotionNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordMissMotionNV(hit_object: anytype, sbt_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, current_time: anytype) Instruction {
        return .{ .hit_object_record_miss_motion_nv = .{
            .hit_object = builders.id(hit_object),
            .sbt_index = builders.id(sbt_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .current_time = builders.id(current_time),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldToObjectNV` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldToObjectNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_to_object_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectToWorldNV` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectToWorldNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_to_world_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectRayDirectionNV` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectRayDirectionNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_ray_direction_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectRayOriginNV` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectRayOriginNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_ray_origin_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectTraceRayMotionNV` instruction with the required operands.
    pub inline fn OpHitObjectTraceRayMotionNV(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cullmask: anytype, sbt_record_offset: anytype, sbt_record_stride: anytype, miss_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, time: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_ray_motion_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cullmask = builders.id(cullmask),
            .sbt_record_offset = builders.id(sbt_record_offset),
            .sbt_record_stride = builders.id(sbt_record_stride),
            .miss_index = builders.id(miss_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .time = builders.id(time),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectGetShaderRecordBufferHandleNV` instruction with the required operands.
    pub inline fn OpHitObjectGetShaderRecordBufferHandleNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_shader_record_buffer_handle_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetShaderBindingTableRecordIndexNV` instruction with the required operands.
    pub inline fn OpHitObjectGetShaderBindingTableRecordIndexNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_shader_binding_table_record_index_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectRecordEmptyNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordEmptyNV(hit_object: anytype) Instruction {
        return .{ .hit_object_record_empty_nv = .{
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectTraceRayNV` instruction with the required operands.
    pub inline fn OpHitObjectTraceRayNV(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cullmask: anytype, sbt_record_offset: anytype, sbt_record_stride: anytype, miss_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_ray_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cullmask = builders.id(cullmask),
            .sbt_record_offset = builders.id(sbt_record_offset),
            .sbt_record_stride = builders.id(sbt_record_stride),
            .miss_index = builders.id(miss_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectRecordHitNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordHitNV(hit_object: anytype, acceleration_structure: anytype, instance_id: anytype, primitive_id: anytype, geometry_index: anytype, hit_kind: anytype, sbt_record_offset: anytype, sbt_record_stride: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, hit_object_attributes: anytype) Instruction {
        return .{ .hit_object_record_hit_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .instance_id = builders.id(instance_id),
            .primitive_id = builders.id(primitive_id),
            .geometry_index = builders.id(geometry_index),
            .hit_kind = builders.id(hit_kind),
            .sbt_record_offset = builders.id(sbt_record_offset),
            .sbt_record_stride = builders.id(sbt_record_stride),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .hit_object_attributes = builders.id(hit_object_attributes),
        } };
    }

    /// Constructs the `OpHitObjectRecordHitWithIndexNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordHitWithIndexNV(hit_object: anytype, acceleration_structure: anytype, instance_id: anytype, primitive_id: anytype, geometry_index: anytype, hit_kind: anytype, sbt_record_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype, hit_object_attributes: anytype) Instruction {
        return .{ .hit_object_record_hit_with_index_nv = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .instance_id = builders.id(instance_id),
            .primitive_id = builders.id(primitive_id),
            .geometry_index = builders.id(geometry_index),
            .hit_kind = builders.id(hit_kind),
            .sbt_record_index = builders.id(sbt_record_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
            .hit_object_attributes = builders.id(hit_object_attributes),
        } };
    }

    /// Constructs the `OpHitObjectRecordMissNV` instruction with the required operands.
    pub inline fn OpHitObjectRecordMissNV(hit_object: anytype, sbt_index: anytype, origin: anytype, t_min: anytype, direction: anytype, t_max: anytype) Instruction {
        return .{ .hit_object_record_miss_nv = .{
            .hit_object = builders.id(hit_object),
            .sbt_index = builders.id(sbt_index),
            .origin = builders.id(origin),
            .t_min = builders.id(t_min),
            .direction = builders.id(direction),
            .t_max = builders.id(t_max),
        } };
    }

    /// Constructs the `OpHitObjectExecuteShaderNV` instruction with the required operands.
    pub inline fn OpHitObjectExecuteShaderNV(hit_object: anytype, payload: anytype) Instruction {
        return .{ .hit_object_execute_shader_nv = .{
            .hit_object = builders.id(hit_object),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectGetCurrentTimeNV` instruction with the required operands.
    pub inline fn OpHitObjectGetCurrentTimeNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_current_time_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetAttributesNV` instruction with the required operands.
    pub inline fn OpHitObjectGetAttributesNV(hit_object: anytype, hit_object_attribute: anytype) Instruction {
        return .{ .hit_object_get_attributes_nv = .{
            .hit_object = builders.id(hit_object),
            .hit_object_attribute = builders.id(hit_object_attribute),
        } };
    }

    /// Constructs the `OpHitObjectGetHitKindNV` instruction with the required operands.
    pub inline fn OpHitObjectGetHitKindNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_hit_kind_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetPrimitiveIndexNV` instruction with the required operands.
    pub inline fn OpHitObjectGetPrimitiveIndexNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_primitive_index_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetGeometryIndexNV` instruction with the required operands.
    pub inline fn OpHitObjectGetGeometryIndexNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_geometry_index_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetInstanceIdNV` instruction with the required operands.
    pub inline fn OpHitObjectGetInstanceIdNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_instance_id_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetInstanceCustomIndexNV` instruction with the required operands.
    pub inline fn OpHitObjectGetInstanceCustomIndexNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_instance_custom_index_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldRayDirectionNV` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldRayDirectionNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_ray_direction_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldRayOriginNV` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldRayOriginNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_ray_origin_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetRayTMaxNV` instruction with the required operands.
    pub inline fn OpHitObjectGetRayTMaxNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_ray_t_max_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetRayTMinNV` instruction with the required operands.
    pub inline fn OpHitObjectGetRayTMinNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_ray_t_min_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsEmptyNV` instruction with the required operands.
    pub inline fn OpHitObjectIsEmptyNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_empty_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsHitNV` instruction with the required operands.
    pub inline fn OpHitObjectIsHitNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_hit_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsMissNV` instruction with the required operands.
    pub inline fn OpHitObjectIsMissNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_miss_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpReorderThreadWithHitObjectNV` instruction with the required operands.
    pub inline fn OpReorderThreadWithHitObjectNV(hit_object: anytype) Instruction {
        return .{ .reorder_thread_with_hit_object_nv = .{
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpReorderThreadWithHitObjectNV` instruction with all operands.
    pub inline fn OpReorderThreadWithHitObjectNVFull(hit_object: anytype, hint: anytype, bits: anytype) Instruction {
        return .{ .reorder_thread_with_hit_object_nv = .{
            .hit_object = builders.id(hit_object),
            .hint = builders.optId(hint),
            .bits = builders.optId(bits),
        } };
    }

    /// Constructs the `OpReorderThreadWithHintNV` instruction with the required operands.
    pub inline fn OpReorderThreadWithHintNV(hint: anytype, bits: anytype) Instruction {
        return .{ .reorder_thread_with_hint_nv = .{
            .hint = builders.id(hint),
            .bits = builders.id(bits),
        } };
    }

    /// Constructs the `OpTypeHitObjectNV` instruction with the required operands.
    pub inline fn OpTypeHitObjectNV(id_result: anytype) Instruction {
        return .{ .type_hit_object_nv = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpImageSampleFootprintNV` instruction with the required operands.
    pub inline fn OpImageSampleFootprintNV(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, granularity: anytype, coarse: anytype) Instruction {
        return .{ .image_sample_footprint_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .granularity = builders.id(granularity),
            .coarse = builders.id(coarse),
        } };
    }

    /// Constructs the `OpImageSampleFootprintNV` instruction with all operands.
    pub inline fn OpImageSampleFootprintNVFull(id_result: anytype, id_result_type: anytype, sampled_image: anytype, coordinate: anytype, granularity: anytype, coarse: anytype, image_operands: anytype) Instruction {
        return .{ .image_sample_footprint_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sampled_image = builders.id(sampled_image),
            .coordinate = builders.id(coordinate),
            .granularity = builders.id(granularity),
            .coarse = builders.id(coarse),
            .image_operands = builders.optBit(enums.ImageOperands, image_operands),
        } };
    }

    /// Constructs the `OpTypeVectorIdEXT` instruction with the required operands.
    pub inline fn OpTypeVectorIdEXT(id_result: anytype, component_type: anytype, component_count: anytype) Instruction {
        return .{ .type_vector_id_ext = .{
            .id_result = builders.id(id_result),
            .component_type = builders.id(component_type),
            .component_count = builders.id(component_count),
        } };
    }

    /// Constructs the `OpCooperativeVectorMatrixMulNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorMatrixMulNV(id_result: anytype, id_result_type: anytype, input: anytype, input_interpretation: anytype, matrix: anytype, matrix_offset: anytype, matrix_interpretation: anytype, m: anytype, k: anytype, memory_layout: anytype, transpose: anytype) Instruction {
        return .{ .cooperative_vector_matrix_mul_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .input_interpretation = builders.id(input_interpretation),
            .matrix = builders.id(matrix),
            .matrix_offset = builders.id(matrix_offset),
            .matrix_interpretation = builders.id(matrix_interpretation),
            .m = builders.id(m),
            .k = builders.id(k),
            .memory_layout = builders.id(memory_layout),
            .transpose = builders.id(transpose),
        } };
    }

    /// Constructs the `OpCooperativeVectorMatrixMulNV` instruction with all operands.
    pub inline fn OpCooperativeVectorMatrixMulNVFull(id_result: anytype, id_result_type: anytype, input: anytype, input_interpretation: anytype, matrix: anytype, matrix_offset: anytype, matrix_interpretation: anytype, m: anytype, k: anytype, memory_layout: anytype, transpose: anytype, matrix_stride: anytype, cooperative_matrix_operands: anytype) Instruction {
        return .{ .cooperative_vector_matrix_mul_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .input_interpretation = builders.id(input_interpretation),
            .matrix = builders.id(matrix),
            .matrix_offset = builders.id(matrix_offset),
            .matrix_interpretation = builders.id(matrix_interpretation),
            .m = builders.id(m),
            .k = builders.id(k),
            .memory_layout = builders.id(memory_layout),
            .transpose = builders.id(transpose),
            .matrix_stride = builders.optId(matrix_stride),
            .cooperative_matrix_operands = builders.optBit(enums.CooperativeMatrixOperands, cooperative_matrix_operands),
        } };
    }

    /// Constructs the `OpCooperativeVectorOuterProductAccumulateNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorOuterProductAccumulateNV(pointer: anytype, offset: anytype, a: anytype, b: anytype, memory_layout: anytype, matrix_interpretation: anytype) Instruction {
        return .{ .cooperative_vector_outer_product_accumulate_nv = .{
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .a = builders.id(a),
            .b = builders.id(b),
            .memory_layout = builders.id(memory_layout),
            .matrix_interpretation = builders.id(matrix_interpretation),
        } };
    }

    /// Constructs the `OpCooperativeVectorOuterProductAccumulateNV` instruction with all operands.
    pub inline fn OpCooperativeVectorOuterProductAccumulateNVFull(pointer: anytype, offset: anytype, a: anytype, b: anytype, memory_layout: anytype, matrix_interpretation: anytype, matrix_stride: anytype) Instruction {
        return .{ .cooperative_vector_outer_product_accumulate_nv = .{
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .a = builders.id(a),
            .b = builders.id(b),
            .memory_layout = builders.id(memory_layout),
            .matrix_interpretation = builders.id(matrix_interpretation),
            .matrix_stride = builders.optId(matrix_stride),
        } };
    }

    /// Constructs the `OpCooperativeVectorReduceSumAccumulateNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorReduceSumAccumulateNV(pointer: anytype, offset: anytype, v: anytype) Instruction {
        return .{ .cooperative_vector_reduce_sum_accumulate_nv = .{
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .v = builders.id(v),
        } };
    }

    /// Constructs the `OpCooperativeVectorMatrixMulAddNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorMatrixMulAddNV(id_result: anytype, id_result_type: anytype, input: anytype, input_interpretation: anytype, matrix: anytype, matrix_offset: anytype, matrix_interpretation: anytype, bias: anytype, bias_offset: anytype, bias_interpretation: anytype, m: anytype, k: anytype, memory_layout: anytype, transpose: anytype) Instruction {
        return .{ .cooperative_vector_matrix_mul_add_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .input_interpretation = builders.id(input_interpretation),
            .matrix = builders.id(matrix),
            .matrix_offset = builders.id(matrix_offset),
            .matrix_interpretation = builders.id(matrix_interpretation),
            .bias = builders.id(bias),
            .bias_offset = builders.id(bias_offset),
            .bias_interpretation = builders.id(bias_interpretation),
            .m = builders.id(m),
            .k = builders.id(k),
            .memory_layout = builders.id(memory_layout),
            .transpose = builders.id(transpose),
        } };
    }

    /// Constructs the `OpCooperativeVectorMatrixMulAddNV` instruction with all operands.
    pub inline fn OpCooperativeVectorMatrixMulAddNVFull(id_result: anytype, id_result_type: anytype, input: anytype, input_interpretation: anytype, matrix: anytype, matrix_offset: anytype, matrix_interpretation: anytype, bias: anytype, bias_offset: anytype, bias_interpretation: anytype, m: anytype, k: anytype, memory_layout: anytype, transpose: anytype, matrix_stride: anytype, cooperative_matrix_operands: anytype) Instruction {
        return .{ .cooperative_vector_matrix_mul_add_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .input_interpretation = builders.id(input_interpretation),
            .matrix = builders.id(matrix),
            .matrix_offset = builders.id(matrix_offset),
            .matrix_interpretation = builders.id(matrix_interpretation),
            .bias = builders.id(bias),
            .bias_offset = builders.id(bias_offset),
            .bias_interpretation = builders.id(bias_interpretation),
            .m = builders.id(m),
            .k = builders.id(k),
            .memory_layout = builders.id(memory_layout),
            .transpose = builders.id(transpose),
            .matrix_stride = builders.optId(matrix_stride),
            .cooperative_matrix_operands = builders.optBit(enums.CooperativeMatrixOperands, cooperative_matrix_operands),
        } };
    }

    /// Constructs the `OpCooperativeMatrixConvertUseEXT` instruction with the required operands.
    pub inline fn OpCooperativeMatrixConvertUseEXT(id_result: anytype, id_result_type: anytype, matrix: anytype) Instruction {
        return .{ .cooperative_matrix_convert_use_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
        } };
    }

    /// Constructs the `OpEmitMeshTasksEXT` instruction with the required operands.
    pub inline fn OpEmitMeshTasksEXT(group_count_x: anytype, group_count_y: anytype, group_count_z: anytype) Instruction {
        return .{ .emit_mesh_tasks_ext = .{
            .group_count_x = builders.id(group_count_x),
            .group_count_y = builders.id(group_count_y),
            .group_count_z = builders.id(group_count_z),
        } };
    }

    /// Constructs the `OpEmitMeshTasksEXT` instruction with all operands.
    pub inline fn OpEmitMeshTasksEXTFull(group_count_x: anytype, group_count_y: anytype, group_count_z: anytype, payload: anytype) Instruction {
        return .{ .emit_mesh_tasks_ext = .{
            .group_count_x = builders.id(group_count_x),
            .group_count_y = builders.id(group_count_y),
            .group_count_z = builders.id(group_count_z),
            .payload = builders.optId(payload),
        } };
    }

    /// Constructs the `OpSetMeshOutputsEXT` instruction with the required operands.
    pub inline fn OpSetMeshOutputsEXT(vertex_count: anytype, primitive_count: anytype) Instruction {
        return .{ .set_mesh_outputs_ext = .{
            .vertex_count = builders.id(vertex_count),
            .primitive_count = builders.id(primitive_count),
        } };
    }

    /// Constructs the `OpGroupNonUniformPartitionEXT` instruction with the required operands.
    pub inline fn OpGroupNonUniformPartitionEXT(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .group_non_uniform_partition_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpWritePackedPrimitiveIndices4x8NV` instruction with the required operands.
    pub inline fn OpWritePackedPrimitiveIndices4x8NV(index_offset: anytype, packed_indices: anytype) Instruction {
        return .{ .write_packed_primitive_indices4x8_nv = .{
            .index_offset = builders.id(index_offset),
            .packed_indices = builders.id(packed_indices),
        } };
    }

    /// Constructs the `OpFetchMicroTriangleVertexPositionNV` instruction with the required operands.
    pub inline fn OpFetchMicroTriangleVertexPositionNV(id_result: anytype, id_result_type: anytype, accel: anytype, instance_id: anytype, geometry_index: anytype, primitive_index: anytype, barycentric: anytype) Instruction {
        return .{ .fetch_micro_triangle_vertex_position_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .accel = builders.id(accel),
            .instance_id = builders.id(instance_id),
            .geometry_index = builders.id(geometry_index),
            .primitive_index = builders.id(primitive_index),
            .barycentric = builders.id(barycentric),
        } };
    }

    /// Constructs the `OpFetchMicroTriangleVertexBarycentricNV` instruction with the required operands.
    pub inline fn OpFetchMicroTriangleVertexBarycentricNV(id_result: anytype, id_result_type: anytype, accel: anytype, instance_id: anytype, geometry_index: anytype, primitive_index: anytype, barycentric: anytype) Instruction {
        return .{ .fetch_micro_triangle_vertex_barycentric_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .accel = builders.id(accel),
            .instance_id = builders.id(instance_id),
            .geometry_index = builders.id(geometry_index),
            .primitive_index = builders.id(primitive_index),
            .barycentric = builders.id(barycentric),
        } };
    }

    /// Constructs the `OpCooperativeVectorLoadNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorLoadNV(id_result: anytype, id_result_type: anytype, pointer: anytype, offset: anytype) Instruction {
        return .{ .cooperative_vector_load_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
        } };
    }

    /// Constructs the `OpCooperativeVectorLoadNV` instruction with all operands.
    pub inline fn OpCooperativeVectorLoadNVFull(id_result: anytype, id_result_type: anytype, pointer: anytype, offset: anytype, memory_access: anytype) Instruction {
        return .{ .cooperative_vector_load_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpCooperativeVectorStoreNV` instruction with the required operands.
    pub inline fn OpCooperativeVectorStoreNV(pointer: anytype, offset: anytype, object: anytype) Instruction {
        return .{ .cooperative_vector_store_nv = .{
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .object = builders.id(object),
        } };
    }

    /// Constructs the `OpCooperativeVectorStoreNV` instruction with all operands.
    pub inline fn OpCooperativeVectorStoreNVFull(pointer: anytype, offset: anytype, object: anytype, memory_access: anytype) Instruction {
        return .{ .cooperative_vector_store_nv = .{
            .pointer = builders.id(pointer),
            .offset = builders.id(offset),
            .object = builders.id(object),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpHitObjectRecordFromQueryEXT` instruction with the required operands.
    pub inline fn OpHitObjectRecordFromQueryEXT(hit_object: anytype, ray_query: anytype, sbt_record_index: anytype, hit_object_attributes: anytype) Instruction {
        return .{ .hit_object_record_from_query_ext = .{
            .hit_object = builders.id(hit_object),
            .ray_query = builders.id(ray_query),
            .sbt_record_index = builders.id(sbt_record_index),
            .hit_object_attributes = builders.id(hit_object_attributes),
        } };
    }

    /// Constructs the `OpHitObjectRecordFromQueryEXT` instruction with all operands.
    pub inline fn OpHitObjectRecordFromQueryEXTFull(hit_object: anytype, ray_query: anytype, sbt_record_index: anytype, hit_object_attributes: anytype, hit_kind: anytype) Instruction {
        return .{ .hit_object_record_from_query_ext = .{
            .hit_object = builders.id(hit_object),
            .ray_query = builders.id(ray_query),
            .sbt_record_index = builders.id(sbt_record_index),
            .hit_object_attributes = builders.id(hit_object_attributes),
            .hit_kind = builders.optId(hit_kind),
        } };
    }

    /// Constructs the `OpHitObjectRecordMissEXT` instruction with the required operands.
    pub inline fn OpHitObjectRecordMissEXT(hit_object: anytype, ray_flags: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype) Instruction {
        return .{ .hit_object_record_miss_ext = .{
            .hit_object = builders.id(hit_object),
            .ray_flags = builders.id(ray_flags),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
        } };
    }

    /// Constructs the `OpHitObjectRecordMissMotionEXT` instruction with the required operands.
    pub inline fn OpHitObjectRecordMissMotionEXT(hit_object: anytype, ray_flags: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, current_time: anytype) Instruction {
        return .{ .hit_object_record_miss_motion_ext = .{
            .hit_object = builders.id(hit_object),
            .ray_flags = builders.id(ray_flags),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .current_time = builders.id(current_time),
        } };
    }

    /// Constructs the `OpHitObjectGetIntersectionTriangleVertexPositionsEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetIntersectionTriangleVertexPositionsEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_intersection_triangle_vertex_positions_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetRayFlagsEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetRayFlagsEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_ray_flags_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectSetShaderBindingTableRecordIndexEXT` instruction with the required operands.
    pub inline fn OpHitObjectSetShaderBindingTableRecordIndexEXT(hit_object: anytype, sbt_record_index: anytype) Instruction {
        return .{ .hit_object_set_shader_binding_table_record_index_ext = .{
            .hit_object = builders.id(hit_object),
            .sbt_record_index = builders.id(sbt_record_index),
        } };
    }

    /// Constructs the `OpHitObjectReorderExecuteShaderEXT` instruction with the required operands.
    pub inline fn OpHitObjectReorderExecuteShaderEXT(hit_object: anytype, payload: anytype) Instruction {
        return .{ .hit_object_reorder_execute_shader_ext = .{
            .hit_object = builders.id(hit_object),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectReorderExecuteShaderEXT` instruction with all operands.
    pub inline fn OpHitObjectReorderExecuteShaderEXTFull(hit_object: anytype, payload: anytype, hint: anytype, bits: anytype) Instruction {
        return .{ .hit_object_reorder_execute_shader_ext = .{
            .hit_object = builders.id(hit_object),
            .payload = builders.id(payload),
            .hint = builders.optId(hint),
            .bits = builders.optId(bits),
        } };
    }

    /// Constructs the `OpHitObjectTraceReorderExecuteEXT` instruction with the required operands.
    pub inline fn OpHitObjectTraceReorderExecuteEXT(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_reorder_execute_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectTraceReorderExecuteEXT` instruction with all operands.
    pub inline fn OpHitObjectTraceReorderExecuteEXTFull(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, payload: anytype, hint: anytype, bits: anytype) Instruction {
        return .{ .hit_object_trace_reorder_execute_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .payload = builders.id(payload),
            .hint = builders.optId(hint),
            .bits = builders.optId(bits),
        } };
    }

    /// Constructs the `OpHitObjectTraceMotionReorderExecuteEXT` instruction with the required operands.
    pub inline fn OpHitObjectTraceMotionReorderExecuteEXT(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, current_time: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_motion_reorder_execute_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .current_time = builders.id(current_time),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectTraceMotionReorderExecuteEXT` instruction with all operands.
    pub inline fn OpHitObjectTraceMotionReorderExecuteEXTFull(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, current_time: anytype, payload: anytype, hint: anytype, bits: anytype) Instruction {
        return .{ .hit_object_trace_motion_reorder_execute_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .current_time = builders.id(current_time),
            .payload = builders.id(payload),
            .hint = builders.optId(hint),
            .bits = builders.optId(bits),
        } };
    }

    /// Constructs the `OpTypeHitObjectEXT` instruction with the required operands.
    pub inline fn OpTypeHitObjectEXT(id_result: anytype) Instruction {
        return .{ .type_hit_object_ext = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpReorderThreadWithHintEXT` instruction with the required operands.
    pub inline fn OpReorderThreadWithHintEXT(hint: anytype, bits: anytype) Instruction {
        return .{ .reorder_thread_with_hint_ext = .{
            .hint = builders.id(hint),
            .bits = builders.id(bits),
        } };
    }

    /// Constructs the `OpReorderThreadWithHitObjectEXT` instruction with the required operands.
    pub inline fn OpReorderThreadWithHitObjectEXT(hit_object: anytype) Instruction {
        return .{ .reorder_thread_with_hit_object_ext = .{
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpReorderThreadWithHitObjectEXT` instruction with all operands.
    pub inline fn OpReorderThreadWithHitObjectEXTFull(hit_object: anytype, hint: anytype, bits: anytype) Instruction {
        return .{ .reorder_thread_with_hit_object_ext = .{
            .hit_object = builders.id(hit_object),
            .hint = builders.optId(hint),
            .bits = builders.optId(bits),
        } };
    }

    /// Constructs the `OpHitObjectTraceRayEXT` instruction with the required operands.
    pub inline fn OpHitObjectTraceRayEXT(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_ray_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectTraceRayMotionEXT` instruction with the required operands.
    pub inline fn OpHitObjectTraceRayMotionEXT(hit_object: anytype, acceleration_structure: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, current_time: anytype, payload: anytype) Instruction {
        return .{ .hit_object_trace_ray_motion_ext = .{
            .hit_object = builders.id(hit_object),
            .acceleration_structure = builders.id(acceleration_structure),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .current_time = builders.id(current_time),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectRecordEmptyEXT` instruction with the required operands.
    pub inline fn OpHitObjectRecordEmptyEXT(hit_object: anytype) Instruction {
        return .{ .hit_object_record_empty_ext = .{
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectExecuteShaderEXT` instruction with the required operands.
    pub inline fn OpHitObjectExecuteShaderEXT(hit_object: anytype, payload: anytype) Instruction {
        return .{ .hit_object_execute_shader_ext = .{
            .hit_object = builders.id(hit_object),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpHitObjectGetCurrentTimeEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetCurrentTimeEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_current_time_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetAttributesEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetAttributesEXT(hit_object: anytype, hit_object_attribute: anytype) Instruction {
        return .{ .hit_object_get_attributes_ext = .{
            .hit_object = builders.id(hit_object),
            .hit_object_attribute = builders.id(hit_object_attribute),
        } };
    }

    /// Constructs the `OpHitObjectGetHitKindEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetHitKindEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_hit_kind_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetPrimitiveIndexEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetPrimitiveIndexEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_primitive_index_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetGeometryIndexEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetGeometryIndexEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_geometry_index_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetInstanceIdEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetInstanceIdEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_instance_id_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetInstanceCustomIndexEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetInstanceCustomIndexEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_instance_custom_index_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectRayOriginEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectRayOriginEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_ray_origin_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectRayDirectionEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectRayDirectionEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_ray_direction_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldRayDirectionEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldRayDirectionEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_ray_direction_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldRayOriginEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldRayOriginEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_ray_origin_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetObjectToWorldEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetObjectToWorldEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_object_to_world_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetWorldToObjectEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetWorldToObjectEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_world_to_object_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetRayTMaxEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetRayTMaxEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_ray_t_max_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpReportIntersectionKHR` instruction with the required operands.
    pub inline fn OpReportIntersectionKHR(id_result: anytype, id_result_type: anytype, hit: anytype, hit_kind: anytype) Instruction {
        return .{ .report_intersection_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit = builders.id(hit),
            .hit_kind = builders.id(hit_kind),
        } };
    }

    /// Constructs the `OpTraceNV` instruction with the required operands.
    pub inline fn OpTraceNV(accel: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, payload_id: anytype) Instruction {
        return .{ .trace_nv = .{
            .accel = builders.id(accel),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .payload_id = builders.id(payload_id),
        } };
    }

    /// Constructs the `OpTraceMotionNV` instruction with the required operands.
    pub inline fn OpTraceMotionNV(accel: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, time: anytype, payload_id: anytype) Instruction {
        return .{ .trace_motion_nv = .{
            .accel = builders.id(accel),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .time = builders.id(time),
            .payload_id = builders.id(payload_id),
        } };
    }

    /// Constructs the `OpTraceRayMotionNV` instruction with the required operands.
    pub inline fn OpTraceRayMotionNV(accel: anytype, ray_flags: anytype, cull_mask: anytype, sbt_offset: anytype, sbt_stride: anytype, miss_index: anytype, ray_origin: anytype, ray_tmin: anytype, ray_direction: anytype, ray_tmax: anytype, time: anytype, payload: anytype) Instruction {
        return .{ .trace_ray_motion_nv = .{
            .accel = builders.id(accel),
            .ray_flags = builders.id(ray_flags),
            .cull_mask = builders.id(cull_mask),
            .sbt_offset = builders.id(sbt_offset),
            .sbt_stride = builders.id(sbt_stride),
            .miss_index = builders.id(miss_index),
            .ray_origin = builders.id(ray_origin),
            .ray_tmin = builders.id(ray_tmin),
            .ray_direction = builders.id(ray_direction),
            .ray_tmax = builders.id(ray_tmax),
            .time = builders.id(time),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionTriangleVertexPositionsKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionTriangleVertexPositionsKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_triangle_vertex_positions_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpTypeAccelerationStructureKHR` instruction with the required operands.
    pub inline fn OpTypeAccelerationStructureKHR(id_result: anytype) Instruction {
        return .{ .type_acceleration_structure_khr = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpExecuteCallableNV` instruction with the required operands.
    pub inline fn OpExecuteCallableNV(sbt_index: anytype, callable_data_id: anytype) Instruction {
        return .{ .execute_callable_nv = .{
            .sbt_index = builders.id(sbt_index),
            .callable_data_id = builders.id(callable_data_id),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionClusterIdNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionClusterIdNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_cluster_id_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpHitObjectGetClusterIdNV` instruction with the required operands.
    pub inline fn OpHitObjectGetClusterIdNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_cluster_id_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetRayTMinEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetRayTMinEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_ray_t_min_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetShaderBindingTableRecordIndexEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetShaderBindingTableRecordIndexEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_shader_binding_table_record_index_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetShaderRecordBufferHandleEXT` instruction with the required operands.
    pub inline fn OpHitObjectGetShaderRecordBufferHandleEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_shader_record_buffer_handle_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsEmptyEXT` instruction with the required operands.
    pub inline fn OpHitObjectIsEmptyEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_empty_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsHitEXT` instruction with the required operands.
    pub inline fn OpHitObjectIsHitEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_hit_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsMissEXT` instruction with the required operands.
    pub inline fn OpHitObjectIsMissEXT(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_miss_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpTypeCooperativeMatrixNV` instruction with the required operands.
    pub inline fn OpTypeCooperativeMatrixNV(id_result: anytype, component_type: anytype, execution: anytype, rows: anytype, columns: anytype) Instruction {
        return .{ .type_cooperative_matrix_nv = .{
            .id_result = builders.id(id_result),
            .component_type = builders.id(component_type),
            .execution = builders.id(execution),
            .rows = builders.id(rows),
            .columns = builders.id(columns),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLoadNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixLoadNV(id_result: anytype, id_result_type: anytype, pointer: anytype, stride: anytype, column_major: anytype) Instruction {
        return .{ .cooperative_matrix_load_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .stride = builders.id(stride),
            .column_major = builders.id(column_major),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLoadNV` instruction with all operands.
    pub inline fn OpCooperativeMatrixLoadNVFull(id_result: anytype, id_result_type: anytype, pointer: anytype, stride: anytype, column_major: anytype, memory_access: anytype) Instruction {
        return .{ .cooperative_matrix_load_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .stride = builders.id(stride),
            .column_major = builders.id(column_major),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpCooperativeMatrixStoreNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixStoreNV(pointer: anytype, object: anytype, stride: anytype, column_major: anytype) Instruction {
        return .{ .cooperative_matrix_store_nv = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .stride = builders.id(stride),
            .column_major = builders.id(column_major),
        } };
    }

    /// Constructs the `OpCooperativeMatrixStoreNV` instruction with all operands.
    pub inline fn OpCooperativeMatrixStoreNVFull(pointer: anytype, object: anytype, stride: anytype, column_major: anytype, memory_access: anytype) Instruction {
        return .{ .cooperative_matrix_store_nv = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .stride = builders.id(stride),
            .column_major = builders.id(column_major),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpCooperativeMatrixMulAddNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixMulAddNV(id_result: anytype, id_result_type: anytype, a: anytype, b: anytype, c: anytype) Instruction {
        return .{ .cooperative_matrix_mul_add_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .b = builders.id(b),
            .c = builders.id(c),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLengthNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixLengthNV(id_result: anytype, id_result_type: anytype, type_: anytype) Instruction {
        return .{ .cooperative_matrix_length_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .type_ = builders.id(type_),
        } };
    }

    /// Constructs the `OpCooperativeMatrixGetCoordinateEXT` instruction with the required operands.
    pub inline fn OpCooperativeMatrixGetCoordinateEXT(id_result: anytype, id_result_type: anytype, matrix: anytype, index: anytype) Instruction {
        return .{ .cooperative_matrix_get_coordinate_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .index = builders.id(index),
        } };
    }

    /// Constructs the `OpCooperativeMatrixReduceEXT` instruction with the required operands.
    pub inline fn OpCooperativeMatrixReduceEXT(id_result: anytype, id_result_type: anytype, matrix: anytype, reduce: anytype, combine_func: anytype) Instruction {
        return .{ .cooperative_matrix_reduce_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .reduce = enums.CooperativeMatrixReduce.fromAny(reduce),
            .combine_func = builders.id(combine_func),
        } };
    }

    /// Constructs the `OpCooperativeMatrixLoadTensorNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixLoadTensorNV(id_result: anytype, id_result_type: anytype, pointer: anytype, object: anytype, tensor_layout: anytype, memory_operand: anytype, tensor_addressing_operands: anytype) Instruction {
        return .{ .cooperative_matrix_load_tensor_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .tensor_layout = builders.id(tensor_layout),
            .memory_operand = enums.MemoryAccess.fromAny(memory_operand),
            .tensor_addressing_operands = enums.TensorAddressingOperands.fromAny(tensor_addressing_operands),
        } };
    }

    /// Constructs the `OpCooperativeMatrixStoreTensorNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixStoreTensorNV(pointer: anytype, object: anytype, tensor_layout: anytype, memory_operand: anytype, tensor_addressing_operands: anytype) Instruction {
        return .{ .cooperative_matrix_store_tensor_nv = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .tensor_layout = builders.id(tensor_layout),
            .memory_operand = enums.MemoryAccess.fromAny(memory_operand),
            .tensor_addressing_operands = enums.TensorAddressingOperands.fromAny(tensor_addressing_operands),
        } };
    }

    /// Constructs the `OpCooperativeMatrixPerElementOpEXT` instruction with the required operands.
    pub inline fn OpCooperativeMatrixPerElementOpEXT(id_result: anytype, id_result_type: anytype, matrix: anytype, func: anytype) Instruction {
        return .{ .cooperative_matrix_per_element_op_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .func = builders.id(func),
        } };
    }

    /// Constructs the `OpCooperativeMatrixPerElementOpEXT` instruction with all operands.
    pub inline fn OpCooperativeMatrixPerElementOpEXTFull(id_result: anytype, id_result_type: anytype, matrix: anytype, func: anytype, operands: anytype) Instruction {
        return .{ .cooperative_matrix_per_element_op_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
            .func = builders.id(func),
            .operands = builders.idSlice(operands),
        } };
    }

    /// Constructs the `OpTypeTensorLayoutNV` instruction with the required operands.
    pub inline fn OpTypeTensorLayoutNV(id_result: anytype, dim: anytype, clamp_mode: anytype) Instruction {
        return .{ .type_tensor_layout_nv = .{
            .id_result = builders.id(id_result),
            .dim = builders.id(dim),
            .clamp_mode = builders.id(clamp_mode),
        } };
    }

    /// Constructs the `OpTypeTensorViewNV` instruction with the required operands.
    pub inline fn OpTypeTensorViewNV(id_result: anytype, dim: anytype, has_dimensions: anytype) Instruction {
        return .{ .type_tensor_view_nv = .{
            .id_result = builders.id(id_result),
            .dim = builders.id(dim),
            .has_dimensions = builders.id(has_dimensions),
        } };
    }

    /// Constructs the `OpTypeTensorViewNV` instruction with all operands.
    pub inline fn OpTypeTensorViewNVFull(id_result: anytype, dim: anytype, has_dimensions: anytype, p: anytype) Instruction {
        return .{ .type_tensor_view_nv = .{
            .id_result = builders.id(id_result),
            .dim = builders.id(dim),
            .has_dimensions = builders.id(has_dimensions),
            .p = builders.idSlice(p),
        } };
    }

    /// Constructs the `OpCreateTensorLayoutNV` instruction with the required operands.
    pub inline fn OpCreateTensorLayoutNV(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .create_tensor_layout_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTensorLayoutSetDimensionNV` instruction with the required operands.
    pub inline fn OpTensorLayoutSetDimensionNV(id_result: anytype, id_result_type: anytype, tensor_layout: anytype) Instruction {
        return .{ .tensor_layout_set_dimension_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
        } };
    }

    /// Constructs the `OpTensorLayoutSetDimensionNV` instruction with all operands.
    pub inline fn OpTensorLayoutSetDimensionNVFull(id_result: anytype, id_result_type: anytype, tensor_layout: anytype, dim: anytype) Instruction {
        return .{ .tensor_layout_set_dimension_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
            .dim = builders.idSlice(dim),
        } };
    }

    /// Constructs the `OpTensorLayoutSetStrideNV` instruction with the required operands.
    pub inline fn OpTensorLayoutSetStrideNV(id_result: anytype, id_result_type: anytype, tensor_layout: anytype) Instruction {
        return .{ .tensor_layout_set_stride_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
        } };
    }

    /// Constructs the `OpTensorLayoutSetStrideNV` instruction with all operands.
    pub inline fn OpTensorLayoutSetStrideNVFull(id_result: anytype, id_result_type: anytype, tensor_layout: anytype, stride: anytype) Instruction {
        return .{ .tensor_layout_set_stride_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
            .stride = builders.idSlice(stride),
        } };
    }

    /// Constructs the `OpTensorLayoutSliceNV` instruction with the required operands.
    pub inline fn OpTensorLayoutSliceNV(id_result: anytype, id_result_type: anytype, tensor_layout: anytype) Instruction {
        return .{ .tensor_layout_slice_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
        } };
    }

    /// Constructs the `OpTensorLayoutSliceNV` instruction with all operands.
    pub inline fn OpTensorLayoutSliceNVFull(id_result: anytype, id_result_type: anytype, tensor_layout: anytype, operands: anytype) Instruction {
        return .{ .tensor_layout_slice_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
            .operands = builders.idSlice(operands),
        } };
    }

    /// Constructs the `OpTensorLayoutSetClampValueNV` instruction with the required operands.
    pub inline fn OpTensorLayoutSetClampValueNV(id_result: anytype, id_result_type: anytype, tensor_layout: anytype, value: anytype) Instruction {
        return .{ .tensor_layout_set_clamp_value_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpCreateTensorViewNV` instruction with the required operands.
    pub inline fn OpCreateTensorViewNV(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .create_tensor_view_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTensorViewSetDimensionNV` instruction with the required operands.
    pub inline fn OpTensorViewSetDimensionNV(id_result: anytype, id_result_type: anytype, tensor_view: anytype) Instruction {
        return .{ .tensor_view_set_dimension_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_view = builders.id(tensor_view),
        } };
    }

    /// Constructs the `OpTensorViewSetDimensionNV` instruction with all operands.
    pub inline fn OpTensorViewSetDimensionNVFull(id_result: anytype, id_result_type: anytype, tensor_view: anytype, dim: anytype) Instruction {
        return .{ .tensor_view_set_dimension_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_view = builders.id(tensor_view),
            .dim = builders.idSlice(dim),
        } };
    }

    /// Constructs the `OpTensorViewSetStrideNV` instruction with the required operands.
    pub inline fn OpTensorViewSetStrideNV(id_result: anytype, id_result_type: anytype, tensor_view: anytype) Instruction {
        return .{ .tensor_view_set_stride_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_view = builders.id(tensor_view),
        } };
    }

    /// Constructs the `OpTensorViewSetStrideNV` instruction with all operands.
    pub inline fn OpTensorViewSetStrideNVFull(id_result: anytype, id_result_type: anytype, tensor_view: anytype, stride: anytype) Instruction {
        return .{ .tensor_view_set_stride_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_view = builders.id(tensor_view),
            .stride = builders.idSlice(stride),
        } };
    }

    /// Constructs the `OpIsHelperInvocationEXT` instruction with the required operands.
    pub inline fn OpIsHelperInvocationEXT(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .is_helper_invocation_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTensorViewSetClipNV` instruction with the required operands.
    pub inline fn OpTensorViewSetClipNV(id_result: anytype, id_result_type: anytype, tensor_view: anytype, clip_row_offset: anytype, clip_row_span: anytype, clip_col_offset: anytype, clip_col_span: anytype) Instruction {
        return .{ .tensor_view_set_clip_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_view = builders.id(tensor_view),
            .clip_row_offset = builders.id(clip_row_offset),
            .clip_row_span = builders.id(clip_row_span),
            .clip_col_offset = builders.id(clip_col_offset),
            .clip_col_span = builders.id(clip_col_span),
        } };
    }

    /// Constructs the `OpTensorLayoutSetBlockSizeNV` instruction with the required operands.
    pub inline fn OpTensorLayoutSetBlockSizeNV(id_result: anytype, id_result_type: anytype, tensor_layout: anytype) Instruction {
        return .{ .tensor_layout_set_block_size_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
        } };
    }

    /// Constructs the `OpTensorLayoutSetBlockSizeNV` instruction with all operands.
    pub inline fn OpTensorLayoutSetBlockSizeNVFull(id_result: anytype, id_result_type: anytype, tensor_layout: anytype, block_size: anytype) Instruction {
        return .{ .tensor_layout_set_block_size_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .tensor_layout = builders.id(tensor_layout),
            .block_size = builders.idSlice(block_size),
        } };
    }

    /// Constructs the `OpCooperativeMatrixTransposeNV` instruction with the required operands.
    pub inline fn OpCooperativeMatrixTransposeNV(id_result: anytype, id_result_type: anytype, matrix: anytype) Instruction {
        return .{ .cooperative_matrix_transpose_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .matrix = builders.id(matrix),
        } };
    }

    /// Constructs the `OpConvertUToImageNV` instruction with the required operands.
    pub inline fn OpConvertUToImageNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_u_to_image_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertUToSamplerNV` instruction with the required operands.
    pub inline fn OpConvertUToSamplerNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_u_to_sampler_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertImageToUNV` instruction with the required operands.
    pub inline fn OpConvertImageToUNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_image_to_unv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertSamplerToUNV` instruction with the required operands.
    pub inline fn OpConvertSamplerToUNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_sampler_to_unv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertUToSampledImageNV` instruction with the required operands.
    pub inline fn OpConvertUToSampledImageNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_u_to_sampled_image_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertSampledImageToUNV` instruction with the required operands.
    pub inline fn OpConvertSampledImageToUNV(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_sampled_image_to_unv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpSamplerImageAddressingModeNV` instruction with the required operands.
    pub inline fn OpSamplerImageAddressingModeNV(bit_width: u32) Instruction {
        return .{ .sampler_image_addressing_mode_nv = .{
            .bit_width = bit_width,
        } };
    }

    /// Constructs the `OpRawAccessChainNV` instruction with the required operands.
    pub inline fn OpRawAccessChainNV(id_result: anytype, id_result_type: anytype, base: anytype, byte_stride: anytype, element_index: anytype, byte_offset: anytype) Instruction {
        return .{ .raw_access_chain_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .byte_stride = builders.id(byte_stride),
            .element_index = builders.id(element_index),
            .byte_offset = builders.id(byte_offset),
        } };
    }

    /// Constructs the `OpRawAccessChainNV` instruction with all operands.
    pub inline fn OpRawAccessChainNVFull(id_result: anytype, id_result_type: anytype, base: anytype, byte_stride: anytype, element_index: anytype, byte_offset: anytype, raw_access_chain_operands: anytype) Instruction {
        return .{ .raw_access_chain_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .base = builders.id(base),
            .byte_stride = builders.id(byte_stride),
            .element_index = builders.id(element_index),
            .byte_offset = builders.id(byte_offset),
            .raw_access_chain_operands = builders.optBit(enums.RawAccessChainOperands, raw_access_chain_operands),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionSpherePositionNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionSpherePositionNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_sphere_position_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionSphereRadiusNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionSphereRadiusNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_sphere_radius_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionLSSPositionsNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionLSSPositionsNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_lss_positions_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionLSSRadiiNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionLSSRadiiNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_lss_radii_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionLSSHitValueNV` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionLSSHitValueNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_lss_hit_value_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpHitObjectGetSpherePositionNV` instruction with the required operands.
    pub inline fn OpHitObjectGetSpherePositionNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_sphere_position_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetSphereRadiusNV` instruction with the required operands.
    pub inline fn OpHitObjectGetSphereRadiusNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_sphere_radius_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetLSSPositionsNV` instruction with the required operands.
    pub inline fn OpHitObjectGetLSSPositionsNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_lss_positions_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectGetLSSRadiiNV` instruction with the required operands.
    pub inline fn OpHitObjectGetLSSRadiiNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_get_lss_radii_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsSphereHitNV` instruction with the required operands.
    pub inline fn OpHitObjectIsSphereHitNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_sphere_hit_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpHitObjectIsLSSHitNV` instruction with the required operands.
    pub inline fn OpHitObjectIsLSSHitNV(id_result: anytype, id_result_type: anytype, hit_object: anytype) Instruction {
        return .{ .hit_object_is_lss_hit_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .hit_object = builders.id(hit_object),
        } };
    }

    /// Constructs the `OpRayQueryIsSphereHitNV` instruction with the required operands.
    pub inline fn OpRayQueryIsSphereHitNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_is_sphere_hit_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryIsLSSHitNV` instruction with the required operands.
    pub inline fn OpRayQueryIsLSSHitNV(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_is_lss_hit_nv = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpSubgroupShuffleINTEL` instruction with the required operands.
    pub inline fn OpSubgroupShuffleINTEL(id_result: anytype, id_result_type: anytype, data: anytype, invocation_id: anytype) Instruction {
        return .{ .subgroup_shuffle_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .data = builders.id(data),
            .invocation_id = builders.id(invocation_id),
        } };
    }

    /// Constructs the `OpSubgroupShuffleDownINTEL` instruction with the required operands.
    pub inline fn OpSubgroupShuffleDownINTEL(id_result: anytype, id_result_type: anytype, current: anytype, next: anytype, delta: anytype) Instruction {
        return .{ .subgroup_shuffle_down_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .current = builders.id(current),
            .next = builders.id(next),
            .delta = builders.id(delta),
        } };
    }

    /// Constructs the `OpSubgroupShuffleUpINTEL` instruction with the required operands.
    pub inline fn OpSubgroupShuffleUpINTEL(id_result: anytype, id_result_type: anytype, previous: anytype, current: anytype, delta: anytype) Instruction {
        return .{ .subgroup_shuffle_up_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .previous = builders.id(previous),
            .current = builders.id(current),
            .delta = builders.id(delta),
        } };
    }

    /// Constructs the `OpSubgroupShuffleXorINTEL` instruction with the required operands.
    pub inline fn OpSubgroupShuffleXorINTEL(id_result: anytype, id_result_type: anytype, data: anytype, value: anytype) Instruction {
        return .{ .subgroup_shuffle_xor_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .data = builders.id(data),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpSubgroupBlockReadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupBlockReadINTEL(id_result: anytype, id_result_type: anytype, ptr: anytype) Instruction {
        return .{ .subgroup_block_read_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ptr = builders.id(ptr),
        } };
    }

    /// Constructs the `OpSubgroupBlockWriteINTEL` instruction with the required operands.
    pub inline fn OpSubgroupBlockWriteINTEL(ptr: anytype, data: anytype) Instruction {
        return .{ .subgroup_block_write_intel = .{
            .ptr = builders.id(ptr),
            .data = builders.id(data),
        } };
    }

    /// Constructs the `OpSubgroupImageBlockReadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupImageBlockReadINTEL(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype) Instruction {
        return .{ .subgroup_image_block_read_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpSubgroupImageBlockWriteINTEL` instruction with the required operands.
    pub inline fn OpSubgroupImageBlockWriteINTEL(image: anytype, coordinate: anytype, data: anytype) Instruction {
        return .{ .subgroup_image_block_write_intel = .{
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .data = builders.id(data),
        } };
    }

    /// Constructs the `OpSubgroupImageMediaBlockReadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupImageMediaBlockReadINTEL(id_result: anytype, id_result_type: anytype, image: anytype, coordinate: anytype, width: anytype, height: anytype) Instruction {
        return .{ .subgroup_image_media_block_read_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .width = builders.id(width),
            .height = builders.id(height),
        } };
    }

    /// Constructs the `OpSubgroupImageMediaBlockWriteINTEL` instruction with the required operands.
    pub inline fn OpSubgroupImageMediaBlockWriteINTEL(image: anytype, coordinate: anytype, width: anytype, height: anytype, data: anytype) Instruction {
        return .{ .subgroup_image_media_block_write_intel = .{
            .image = builders.id(image),
            .coordinate = builders.id(coordinate),
            .width = builders.id(width),
            .height = builders.id(height),
            .data = builders.id(data),
        } };
    }

    /// Constructs the `OpUCountLeadingZerosINTEL` instruction with the required operands.
    pub inline fn OpUCountLeadingZerosINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .u_count_leading_zeros_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpUCountTrailingZerosINTEL` instruction with the required operands.
    pub inline fn OpUCountTrailingZerosINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .u_count_trailing_zeros_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpAbsISubINTEL` instruction with the required operands.
    pub inline fn OpAbsISubINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .abs_i_sub_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpAbsUSubINTEL` instruction with the required operands.
    pub inline fn OpAbsUSubINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .abs_u_sub_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpIAddSatINTEL` instruction with the required operands.
    pub inline fn OpIAddSatINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_add_sat_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUAddSatINTEL` instruction with the required operands.
    pub inline fn OpUAddSatINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_add_sat_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpIAverageINTEL` instruction with the required operands.
    pub inline fn OpIAverageINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_average_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUAverageINTEL` instruction with the required operands.
    pub inline fn OpUAverageINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_average_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpIAverageRoundedINTEL` instruction with the required operands.
    pub inline fn OpIAverageRoundedINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_average_rounded_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUAverageRoundedINTEL` instruction with the required operands.
    pub inline fn OpUAverageRoundedINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_average_rounded_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpISubSatINTEL` instruction with the required operands.
    pub inline fn OpISubSatINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_sub_sat_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUSubSatINTEL` instruction with the required operands.
    pub inline fn OpUSubSatINTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_sub_sat_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpIMul32x16INTEL` instruction with the required operands.
    pub inline fn OpIMul32x16INTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .i_mul32x16_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpUMul32x16INTEL` instruction with the required operands.
    pub inline fn OpUMul32x16INTEL(id_result: anytype, id_result_type: anytype, operand_1: anytype, operand_2: anytype) Instruction {
        return .{ .u_mul32x16_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.id(operand_1),
            .operand_2 = builders.id(operand_2),
        } };
    }

    /// Constructs the `OpConstantFunctionPointerINTEL` instruction with the required operands.
    pub inline fn OpConstantFunctionPointerINTEL(id_result: anytype, id_result_type: anytype, function: anytype) Instruction {
        return .{ .constant_function_pointer_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .function = builders.id(function),
        } };
    }

    /// Constructs the `OpFunctionPointerCallINTEL` instruction with the required operands.
    pub inline fn OpFunctionPointerCallINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .function_pointer_call_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpFunctionPointerCallINTEL` instruction with all operands.
    pub inline fn OpFunctionPointerCallINTELFull(id_result: anytype, id_result_type: anytype, operand_1: anytype) Instruction {
        return .{ .function_pointer_call_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand_1 = builders.idSlice(operand_1),
        } };
    }

    /// Constructs the `OpAsmTargetINTEL` instruction with the required operands.
    pub inline fn OpAsmTargetINTEL(id_result: anytype, asm_target: []const u8) Instruction {
        return .{ .asm_target_intel = .{
            .id_result = builders.id(id_result),
            .asm_target = asm_target,
        } };
    }

    /// Constructs the `OpAsmINTEL` instruction with the required operands.
    pub inline fn OpAsmINTEL(id_result: anytype, id_result_type: anytype, asm_type: anytype, target: anytype, asm_instructions: []const u8, constraints: []const u8) Instruction {
        return .{ .asm_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .asm_type = builders.id(asm_type),
            .target = builders.id(target),
            .asm_instructions = asm_instructions,
            .constraints = constraints,
        } };
    }

    /// Constructs the `OpAsmCallINTEL` instruction with the required operands.
    pub inline fn OpAsmCallINTEL(id_result: anytype, id_result_type: anytype, asm_: anytype) Instruction {
        return .{ .asm_call_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .asm_ = builders.id(asm_),
        } };
    }

    /// Constructs the `OpAsmCallINTEL` instruction with all operands.
    pub inline fn OpAsmCallINTELFull(id_result: anytype, id_result_type: anytype, asm_: anytype, argument: anytype) Instruction {
        return .{ .asm_call_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .asm_ = builders.id(asm_),
            .argument = builders.idSlice(argument),
        } };
    }

    /// Constructs the `OpAtomicFMinEXT` instruction with the required operands.
    pub inline fn OpAtomicFMinEXT(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_f_min_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAtomicFMaxEXT` instruction with the required operands.
    pub inline fn OpAtomicFMaxEXT(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_f_max_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpAssumeTrueKHR` instruction with the required operands.
    pub inline fn OpAssumeTrueKHR(condition: anytype) Instruction {
        return .{ .assume_true_khr = .{
            .condition = builders.id(condition),
        } };
    }

    /// Constructs the `OpExpectKHR` instruction with the required operands.
    pub inline fn OpExpectKHR(id_result: anytype, id_result_type: anytype, value: anytype, expected_value: anytype) Instruction {
        return .{ .expect_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .expected_value = builders.id(expected_value),
        } };
    }

    /// Constructs the `OpDecorateString` instruction with the required operands.
    pub inline fn OpDecorateString(target: anytype, decoration: anytype) Instruction {
        return .{ .decorate_string = .{
            .target = builders.id(target),
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpMemberDecorateString` instruction with the required operands.
    pub inline fn OpMemberDecorateString(struct_type: anytype, member: u32, decoration: anytype) Instruction {
        return .{ .member_decorate_string = .{
            .struct_type = builders.id(struct_type),
            .member = member,
            .decoration = enums.Decoration.fromAny(decoration),
        } };
    }

    /// Constructs the `OpVmeImageINTEL` instruction with the required operands.
    pub inline fn OpVmeImageINTEL(id_result: anytype, id_result_type: anytype, image_type: anytype, sampler: anytype) Instruction {
        return .{ .vme_image_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image_type = builders.id(image_type),
            .sampler = builders.id(sampler),
        } };
    }

    /// Constructs the `OpTypeVmeImageINTEL` instruction with the required operands.
    pub inline fn OpTypeVmeImageINTEL(id_result: anytype, image_type: anytype) Instruction {
        return .{ .type_vme_image_intel = .{
            .id_result = builders.id(id_result),
            .image_type = builders.id(image_type),
        } };
    }

    /// Constructs the `OpTypeAvcImePayloadINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImePayloadINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_payload_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcRefPayloadINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcRefPayloadINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ref_payload_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcSicPayloadINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcSicPayloadINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_sic_payload_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcMcePayloadINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcMcePayloadINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_mce_payload_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcMceResultINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcMceResultINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_mce_result_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcImeResultINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImeResultINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_result_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcImeResultSingleReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImeResultSingleReferenceStreamoutINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_result_single_reference_streamout_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcImeResultDualReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImeResultDualReferenceStreamoutINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_result_dual_reference_streamout_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcImeSingleReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImeSingleReferenceStreaminINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_single_reference_streamin_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcImeDualReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcImeDualReferenceStreaminINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ime_dual_reference_streamin_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcRefResultINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcRefResultINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_ref_result_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpTypeAvcSicResultINTEL` instruction with the required operands.
    pub inline fn OpTypeAvcSicResultINTEL(id_result: anytype) Instruction {
        return .{ .type_avc_sic_result_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultInterBaseMultiReferencePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultInterBaseMultiReferencePenaltyINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_inter_base_multi_reference_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetInterBaseMultiReferencePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetInterBaseMultiReferencePenaltyINTEL(id_result: anytype, id_result_type: anytype, reference_base_penalty: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_inter_base_multi_reference_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .reference_base_penalty = builders.id(reference_base_penalty),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultInterShapePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultInterShapePenaltyINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_inter_shape_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetInterShapePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetInterShapePenaltyINTEL(id_result: anytype, id_result_type: anytype, packed_shape_penalty: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_inter_shape_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_shape_penalty = builders.id(packed_shape_penalty),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultInterDirectionPenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultInterDirectionPenaltyINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_inter_direction_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetInterDirectionPenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetInterDirectionPenaltyINTEL(id_result: anytype, id_result_type: anytype, direction_cost: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_inter_direction_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .direction_cost = builders.id(direction_cost),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultIntraLumaShapePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultIntraLumaShapePenaltyINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_intra_luma_shape_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultInterMotionVectorCostTableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultInterMotionVectorCostTableINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_inter_motion_vector_cost_table_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultHighPenaltyCostTableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultHighPenaltyCostTableINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_high_penalty_cost_table_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultMediumPenaltyCostTableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultMediumPenaltyCostTableINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_medium_penalty_cost_table_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultLowPenaltyCostTableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultLowPenaltyCostTableINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_low_penalty_cost_table_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetMotionVectorCostFunctionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetMotionVectorCostFunctionINTEL(id_result: anytype, id_result_type: anytype, packed_cost_center_delta: anytype, packed_cost_table: anytype, cost_precision: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_motion_vector_cost_function_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_cost_center_delta = builders.id(packed_cost_center_delta),
            .packed_cost_table = builders.id(packed_cost_table),
            .cost_precision = builders.id(cost_precision),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultIntraLumaModePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultIntraLumaModePenaltyINTEL(id_result: anytype, id_result_type: anytype, slice_type: anytype, qp: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_intra_luma_mode_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .slice_type = builders.id(slice_type),
            .qp = builders.id(qp),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultNonDcLumaIntraPenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultNonDcLumaIntraPenaltyINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_non_dc_luma_intra_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetDefaultIntraChromaModeBasePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetDefaultIntraChromaModeBasePenaltyINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_default_intra_chroma_mode_base_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetAcOnlyHaarINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetAcOnlyHaarINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_ac_only_haar_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetSourceInterlacedFieldPolarityINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetSourceInterlacedFieldPolarityINTEL(id_result: anytype, id_result_type: anytype, source_field_polarity: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_source_interlaced_field_polarity_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .source_field_polarity = builders.id(source_field_polarity),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetSingleReferenceInterlacedFieldPolarityINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetSingleReferenceInterlacedFieldPolarityINTEL(id_result: anytype, id_result_type: anytype, reference_field_polarity: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_single_reference_interlaced_field_polarity_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .reference_field_polarity = builders.id(reference_field_polarity),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceSetDualReferenceInterlacedFieldPolaritiesINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceSetDualReferenceInterlacedFieldPolaritiesINTEL(id_result: anytype, id_result_type: anytype, forward_reference_field_polarity: anytype, backward_reference_field_polarity: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_set_dual_reference_interlaced_field_polarities_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .forward_reference_field_polarity = builders.id(forward_reference_field_polarity),
            .backward_reference_field_polarity = builders.id(backward_reference_field_polarity),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToImePayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToImePayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_ime_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToImeResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToImeResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_ime_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToRefPayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToRefPayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_ref_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToRefResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToRefResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_ref_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToSicPayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToSicPayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_sic_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceConvertToSicResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceConvertToSicResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_convert_to_sic_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetMotionVectorsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetMotionVectorsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_motion_vectors_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterDistortionsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterDistortionsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_distortions_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetBestInterDistortionsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetBestInterDistortionsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_best_inter_distortions_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterMajorShapeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterMajorShapeINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_major_shape_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterMinorShapeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterMinorShapeINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_minor_shape_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterDirectionsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterDirectionsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_directions_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterMotionVectorCountINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterMotionVectorCountINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_motion_vector_count_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterReferenceIdsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterReferenceIdsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_reference_ids_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcMceGetInterReferenceInterlacedFieldPolaritiesINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcMceGetInterReferenceInterlacedFieldPolaritiesINTEL(id_result: anytype, id_result_type: anytype, packed_reference_ids: anytype, packed_reference_parameter_field_polarities: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_mce_get_inter_reference_interlaced_field_polarities_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_reference_ids = builders.id(packed_reference_ids),
            .packed_reference_parameter_field_polarities = builders.id(packed_reference_parameter_field_polarities),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeInitializeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeInitializeINTEL(id_result: anytype, id_result_type: anytype, src_coord: anytype, partition_mask: anytype, sad_adjustment: anytype) Instruction {
        return .{ .subgroup_avc_ime_initialize_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_coord = builders.id(src_coord),
            .partition_mask = builders.id(partition_mask),
            .sad_adjustment = builders.id(sad_adjustment),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetSingleReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetSingleReferenceINTEL(id_result: anytype, id_result_type: anytype, ref_offset: anytype, search_window_config: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_single_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ref_offset = builders.id(ref_offset),
            .search_window_config = builders.id(search_window_config),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetDualReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetDualReferenceINTEL(id_result: anytype, id_result_type: anytype, fwd_ref_offset: anytype, bwd_ref_offset: anytype, search_window_config: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_dual_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .fwd_ref_offset = builders.id(fwd_ref_offset),
            .bwd_ref_offset = builders.id(bwd_ref_offset),
            .search_window_config = builders.id(search_window_config),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeRefWindowSizeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeRefWindowSizeINTEL(id_result: anytype, id_result_type: anytype, search_window_config: anytype, dual_ref: anytype) Instruction {
        return .{ .subgroup_avc_ime_ref_window_size_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .search_window_config = builders.id(search_window_config),
            .dual_ref = builders.id(dual_ref),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeAdjustRefOffsetINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeAdjustRefOffsetINTEL(id_result: anytype, id_result_type: anytype, ref_offset: anytype, src_coord: anytype, ref_window_size: anytype, image_size: anytype) Instruction {
        return .{ .subgroup_avc_ime_adjust_ref_offset_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ref_offset = builders.id(ref_offset),
            .src_coord = builders.id(src_coord),
            .ref_window_size = builders.id(ref_window_size),
            .image_size = builders.id(image_size),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeConvertToMcePayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeConvertToMcePayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_convert_to_mce_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetMaxMotionVectorCountINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetMaxMotionVectorCountINTEL(id_result: anytype, id_result_type: anytype, max_motion_vector_count: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_max_motion_vector_count_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .max_motion_vector_count = builders.id(max_motion_vector_count),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetUnidirectionalMixDisableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetUnidirectionalMixDisableINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_unidirectional_mix_disable_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetEarlySearchTerminationThresholdINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetEarlySearchTerminationThresholdINTEL(id_result: anytype, id_result_type: anytype, threshold: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_early_search_termination_threshold_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .threshold = builders.id(threshold),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeSetWeightedSadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeSetWeightedSadINTEL(id_result: anytype, id_result_type: anytype, packed_sad_weights: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_set_weighted_sad_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_sad_weights = builders.id(packed_sad_weights),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithSingleReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithSingleReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_single_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithDualReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithDualReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_dual_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype, streamin_components: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_single_reference_streamin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
            .streamin_components = builders.id(streamin_components),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithDualReferenceStreaminINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype, streamin_components: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_dual_reference_streamin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
            .streamin_components = builders.id(streamin_components),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithSingleReferenceStreamoutINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_single_reference_streamout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithDualReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithDualReferenceStreamoutINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_dual_reference_streamout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithSingleReferenceStreaminoutINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype, streamin_components: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_single_reference_streaminout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
            .streamin_components = builders.id(streamin_components),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeEvaluateWithDualReferenceStreaminoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeEvaluateWithDualReferenceStreaminoutINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype, streamin_components: anytype) Instruction {
        return .{ .subgroup_avc_ime_evaluate_with_dual_reference_streaminout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
            .streamin_components = builders.id(streamin_components),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeConvertToMceResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeConvertToMceResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_convert_to_mce_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetSingleReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetSingleReferenceStreaminINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_single_reference_streamin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetDualReferenceStreaminINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetDualReferenceStreaminINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_dual_reference_streamin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeStripSingleReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeStripSingleReferenceStreamoutINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_strip_single_reference_streamout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeStripDualReferenceStreamoutINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeStripDualReferenceStreamoutINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_strip_dual_reference_streamout_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeMotionVectorsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeMotionVectorsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_single_reference_major_shape_motion_vectors_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeDistortionsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeDistortionsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_single_reference_major_shape_distortions_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeReferenceIdsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutSingleReferenceMajorShapeReferenceIdsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_single_reference_major_shape_reference_ids_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeMotionVectorsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeMotionVectorsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype, direction: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_dual_reference_major_shape_motion_vectors_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
            .direction = builders.id(direction),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeDistortionsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeDistortionsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype, direction: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_dual_reference_major_shape_distortions_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
            .direction = builders.id(direction),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeReferenceIdsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetStreamoutDualReferenceMajorShapeReferenceIdsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype, major_shape: anytype, direction: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_streamout_dual_reference_major_shape_reference_ids_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
            .major_shape = builders.id(major_shape),
            .direction = builders.id(direction),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetBorderReachedINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetBorderReachedINTEL(id_result: anytype, id_result_type: anytype, image_select: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_border_reached_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .image_select = builders.id(image_select),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetTruncatedSearchIndicationINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetTruncatedSearchIndicationINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_truncated_search_indication_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetUnidirectionalEarlySearchTerminationINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetUnidirectionalEarlySearchTerminationINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_unidirectional_early_search_termination_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetWeightingPatternMinimumMotionVectorINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetWeightingPatternMinimumMotionVectorINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_weighting_pattern_minimum_motion_vector_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcImeGetWeightingPatternMinimumDistortionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcImeGetWeightingPatternMinimumDistortionINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ime_get_weighting_pattern_minimum_distortion_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcFmeInitializeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcFmeInitializeINTEL(id_result: anytype, id_result_type: anytype, src_coord: anytype, motion_vectors: anytype, major_shapes: anytype, minor_shapes: anytype, direction: anytype, pixel_resolution: anytype, sad_adjustment: anytype) Instruction {
        return .{ .subgroup_avc_fme_initialize_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_coord = builders.id(src_coord),
            .motion_vectors = builders.id(motion_vectors),
            .major_shapes = builders.id(major_shapes),
            .minor_shapes = builders.id(minor_shapes),
            .direction = builders.id(direction),
            .pixel_resolution = builders.id(pixel_resolution),
            .sad_adjustment = builders.id(sad_adjustment),
        } };
    }

    /// Constructs the `OpSubgroupAvcBmeInitializeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcBmeInitializeINTEL(id_result: anytype, id_result_type: anytype, src_coord: anytype, motion_vectors: anytype, major_shapes: anytype, minor_shapes: anytype, direction: anytype, pixel_resolution: anytype, bidirectional_weight: anytype, sad_adjustment: anytype) Instruction {
        return .{ .subgroup_avc_bme_initialize_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_coord = builders.id(src_coord),
            .motion_vectors = builders.id(motion_vectors),
            .major_shapes = builders.id(major_shapes),
            .minor_shapes = builders.id(minor_shapes),
            .direction = builders.id(direction),
            .pixel_resolution = builders.id(pixel_resolution),
            .bidirectional_weight = builders.id(bidirectional_weight),
            .sad_adjustment = builders.id(sad_adjustment),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefConvertToMcePayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefConvertToMcePayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_convert_to_mce_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefSetBidirectionalMixDisableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefSetBidirectionalMixDisableINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_set_bidirectional_mix_disable_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefSetBilinearFilterEnableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefSetBilinearFilterEnableINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_set_bilinear_filter_enable_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefEvaluateWithSingleReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefEvaluateWithSingleReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_evaluate_with_single_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefEvaluateWithDualReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefEvaluateWithDualReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_evaluate_with_dual_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefEvaluateWithMultiReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefEvaluateWithMultiReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, packed_reference_ids: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_evaluate_with_multi_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .packed_reference_ids = builders.id(packed_reference_ids),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefEvaluateWithMultiReferenceInterlacedINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefEvaluateWithMultiReferenceInterlacedINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, packed_reference_ids: anytype, packed_reference_field_polarities: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_evaluate_with_multi_reference_interlaced_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .packed_reference_ids = builders.id(packed_reference_ids),
            .packed_reference_field_polarities = builders.id(packed_reference_field_polarities),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcRefConvertToMceResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcRefConvertToMceResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_ref_convert_to_mce_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicInitializeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicInitializeINTEL(id_result: anytype, id_result_type: anytype, src_coord: anytype) Instruction {
        return .{ .subgroup_avc_sic_initialize_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_coord = builders.id(src_coord),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicConfigureSkcINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicConfigureSkcINTEL(id_result: anytype, id_result_type: anytype, skip_block_partition_type: anytype, skip_motion_vector_mask: anytype, motion_vectors: anytype, bidirectional_weight: anytype, sad_adjustment: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_configure_skc_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .skip_block_partition_type = builders.id(skip_block_partition_type),
            .skip_motion_vector_mask = builders.id(skip_motion_vector_mask),
            .motion_vectors = builders.id(motion_vectors),
            .bidirectional_weight = builders.id(bidirectional_weight),
            .sad_adjustment = builders.id(sad_adjustment),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicConfigureIpeLumaINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicConfigureIpeLumaINTEL(id_result: anytype, id_result_type: anytype, luma_intra_partition_mask: anytype, intra_neighbour_availabilty: anytype, left_edge_luma_pixels: anytype, upper_left_corner_luma_pixel: anytype, upper_edge_luma_pixels: anytype, upper_right_edge_luma_pixels: anytype, sad_adjustment: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_configure_ipe_luma_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .luma_intra_partition_mask = builders.id(luma_intra_partition_mask),
            .intra_neighbour_availabilty = builders.id(intra_neighbour_availabilty),
            .left_edge_luma_pixels = builders.id(left_edge_luma_pixels),
            .upper_left_corner_luma_pixel = builders.id(upper_left_corner_luma_pixel),
            .upper_edge_luma_pixels = builders.id(upper_edge_luma_pixels),
            .upper_right_edge_luma_pixels = builders.id(upper_right_edge_luma_pixels),
            .sad_adjustment = builders.id(sad_adjustment),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicConfigureIpeLumaChromaINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicConfigureIpeLumaChromaINTEL(id_result: anytype, id_result_type: anytype, luma_intra_partition_mask: anytype, intra_neighbour_availabilty: anytype, left_edge_luma_pixels: anytype, upper_left_corner_luma_pixel: anytype, upper_edge_luma_pixels: anytype, upper_right_edge_luma_pixels: anytype, left_edge_chroma_pixels: anytype, upper_left_corner_chroma_pixel: anytype, upper_edge_chroma_pixels: anytype, sad_adjustment: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_configure_ipe_luma_chroma_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .luma_intra_partition_mask = builders.id(luma_intra_partition_mask),
            .intra_neighbour_availabilty = builders.id(intra_neighbour_availabilty),
            .left_edge_luma_pixels = builders.id(left_edge_luma_pixels),
            .upper_left_corner_luma_pixel = builders.id(upper_left_corner_luma_pixel),
            .upper_edge_luma_pixels = builders.id(upper_edge_luma_pixels),
            .upper_right_edge_luma_pixels = builders.id(upper_right_edge_luma_pixels),
            .left_edge_chroma_pixels = builders.id(left_edge_chroma_pixels),
            .upper_left_corner_chroma_pixel = builders.id(upper_left_corner_chroma_pixel),
            .upper_edge_chroma_pixels = builders.id(upper_edge_chroma_pixels),
            .sad_adjustment = builders.id(sad_adjustment),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetMotionVectorMaskINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetMotionVectorMaskINTEL(id_result: anytype, id_result_type: anytype, skip_block_partition_type: anytype, direction: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_motion_vector_mask_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .skip_block_partition_type = builders.id(skip_block_partition_type),
            .direction = builders.id(direction),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicConvertToMcePayloadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicConvertToMcePayloadINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_convert_to_mce_payload_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetIntraLumaShapePenaltyINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetIntraLumaShapePenaltyINTEL(id_result: anytype, id_result_type: anytype, packed_shape_penalty: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_intra_luma_shape_penalty_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_shape_penalty = builders.id(packed_shape_penalty),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetIntraLumaModeCostFunctionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetIntraLumaModeCostFunctionINTEL(id_result: anytype, id_result_type: anytype, luma_mode_penalty: anytype, luma_packed_neighbor_modes: anytype, luma_packed_non_dc_penalty: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_intra_luma_mode_cost_function_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .luma_mode_penalty = builders.id(luma_mode_penalty),
            .luma_packed_neighbor_modes = builders.id(luma_packed_neighbor_modes),
            .luma_packed_non_dc_penalty = builders.id(luma_packed_non_dc_penalty),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetIntraChromaModeCostFunctionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetIntraChromaModeCostFunctionINTEL(id_result: anytype, id_result_type: anytype, chroma_mode_base_penalty: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_intra_chroma_mode_cost_function_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .chroma_mode_base_penalty = builders.id(chroma_mode_base_penalty),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetBilinearFilterEnableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetBilinearFilterEnableINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_bilinear_filter_enable_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetSkcForwardTransformEnableINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetSkcForwardTransformEnableINTEL(id_result: anytype, id_result_type: anytype, packed_sad_coefficients: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_skc_forward_transform_enable_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .packed_sad_coefficients = builders.id(packed_sad_coefficients),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicSetBlockBasedRawSkipSadINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicSetBlockBasedRawSkipSadINTEL(id_result: anytype, id_result_type: anytype, block_based_skip_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_set_block_based_raw_skip_sad_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .block_based_skip_type = builders.id(block_based_skip_type),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicEvaluateIpeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicEvaluateIpeINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_evaluate_ipe_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicEvaluateWithSingleReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicEvaluateWithSingleReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_evaluate_with_single_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .ref_image = builders.id(ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicEvaluateWithDualReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicEvaluateWithDualReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, fwd_ref_image: anytype, bwd_ref_image: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_evaluate_with_dual_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .fwd_ref_image = builders.id(fwd_ref_image),
            .bwd_ref_image = builders.id(bwd_ref_image),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicEvaluateWithMultiReferenceINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicEvaluateWithMultiReferenceINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, packed_reference_ids: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_evaluate_with_multi_reference_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .packed_reference_ids = builders.id(packed_reference_ids),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicEvaluateWithMultiReferenceInterlacedINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicEvaluateWithMultiReferenceInterlacedINTEL(id_result: anytype, id_result_type: anytype, src_image: anytype, packed_reference_ids: anytype, packed_reference_field_polarities: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_evaluate_with_multi_reference_interlaced_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .src_image = builders.id(src_image),
            .packed_reference_ids = builders.id(packed_reference_ids),
            .packed_reference_field_polarities = builders.id(packed_reference_field_polarities),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicConvertToMceResultINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicConvertToMceResultINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_convert_to_mce_result_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetIpeLumaShapeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetIpeLumaShapeINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_ipe_luma_shape_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetBestIpeLumaDistortionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetBestIpeLumaDistortionINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_best_ipe_luma_distortion_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetBestIpeChromaDistortionINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetBestIpeChromaDistortionINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_best_ipe_chroma_distortion_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetPackedIpeLumaModesINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetPackedIpeLumaModesINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_packed_ipe_luma_modes_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetIpeChromaModeINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetIpeChromaModeINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_ipe_chroma_mode_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetPackedSkcLumaCountThresholdINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetPackedSkcLumaCountThresholdINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_packed_skc_luma_count_threshold_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetPackedSkcLumaSumThresholdINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetPackedSkcLumaSumThresholdINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_packed_skc_luma_sum_threshold_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpSubgroupAvcSicGetInterRawSadsINTEL` instruction with the required operands.
    pub inline fn OpSubgroupAvcSicGetInterRawSadsINTEL(id_result: anytype, id_result_type: anytype, payload: anytype) Instruction {
        return .{ .subgroup_avc_sic_get_inter_raw_sads_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .payload = builders.id(payload),
        } };
    }

    /// Constructs the `OpVariableLengthArrayINTEL` instruction with the required operands.
    pub inline fn OpVariableLengthArrayINTEL(id_result: anytype, id_result_type: anytype, length: anytype) Instruction {
        return .{ .variable_length_array_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .length = builders.id(length),
        } };
    }

    /// Constructs the `OpSaveMemoryINTEL` instruction with the required operands.
    pub inline fn OpSaveMemoryINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .save_memory_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpRestoreMemoryINTEL` instruction with the required operands.
    pub inline fn OpRestoreMemoryINTEL(ptr: anytype) Instruction {
        return .{ .restore_memory_intel = .{
            .ptr = builders.id(ptr),
        } };
    }

    /// Constructs the `OpArbitraryFloatSinCosPiALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatSinCosPiALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, m_result: u32, subnormal: u32, rounding: u32, rounding_accuracy: u32) Instruction {
        return .{ .arbitrary_float_sin_cos_pi_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .m_result = m_result,
            .subnormal = subnormal,
            .rounding = rounding,
            .rounding_accuracy = rounding_accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCastALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatCastALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cast_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCastFromIntALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatCastFromIntALTERA(id_result: anytype, id_result_type: anytype, a: anytype, mresult: u32, from_sign: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cast_from_int_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .mresult = mresult,
            .from_sign = from_sign,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCastToIntALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatCastToIntALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, to_sign: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cast_to_int_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .to_sign = to_sign,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatAddALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatAddALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, m_result: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_add_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .m_result = m_result,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatSubALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatSubALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_sub_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatMulALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatMulALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_mul_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatDivALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatDivALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_div_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatGTALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatGTALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32) Instruction {
        return .{ .arbitrary_float_gtaltera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
        } };
    }

    /// Constructs the `OpArbitraryFloatGEALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatGEALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32) Instruction {
        return .{ .arbitrary_float_gealtera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
        } };
    }

    /// Constructs the `OpArbitraryFloatLTALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatLTALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32) Instruction {
        return .{ .arbitrary_float_ltaltera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
        } };
    }

    /// Constructs the `OpArbitraryFloatLEALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatLEALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32) Instruction {
        return .{ .arbitrary_float_lealtera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
        } };
    }

    /// Constructs the `OpArbitraryFloatEQALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatEQALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32) Instruction {
        return .{ .arbitrary_float_eqaltera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
        } };
    }

    /// Constructs the `OpArbitraryFloatRecipALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatRecipALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_recip_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatRSqrtALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatRSqrtALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_r_sqrt_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCbrtALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatCbrtALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cbrt_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatHypotALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatHypotALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_hypot_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatSqrtALTERA` instruction with the required operands.
    pub inline fn OpArbitraryFloatSqrtALTERA(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_sqrt_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatLogINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatLogINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_log_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatLog2INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatLog2INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_log2_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatLog10INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatLog10INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_log10_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatLog1pINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatLog1pINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_log1p_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatExpINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatExpINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_exp_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatExp2INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatExp2INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_exp2_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatExp10INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatExp10INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_exp10_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatExpm1INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatExpm1INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_expm1_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatSinINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatSinINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_sin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCosINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatCosINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cos_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatSinCosINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatSinCosINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_sin_cos_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatSinPiINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatSinPiINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_sin_pi_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatCosPiINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatCosPiINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_cos_pi_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatASinINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatASinINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_sin_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatASinPiINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatASinPiINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_sin_pi_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatACosINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatACosINTEL(id_result: anytype, id_result_type: anytype, a: anytype, m1: u32, mout: u32, enable_subnormals: u32, rounding_mode: u32, rounding_accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_cos_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .m1 = m1,
            .mout = mout,
            .enable_subnormals = enable_subnormals,
            .rounding_mode = rounding_mode,
            .rounding_accuracy = rounding_accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatACosPiINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatACosPiINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_cos_pi_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatATanINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatATanINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_tan_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatATanPiINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatATanPiINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_tan_pi_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatATan2INTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatATan2INTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_a_tan2_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatPowINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatPowINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_pow_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatPowRINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatPowRINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, mb: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_pow_rintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .mb = mb,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpArbitraryFloatPowNINTEL` instruction with the required operands.
    pub inline fn OpArbitraryFloatPowNINTEL(id_result: anytype, id_result_type: anytype, a: anytype, ma: u32, b: anytype, sign_of_b: u32, mresult: u32, subnormal: u32, rounding: u32, accuracy: u32) Instruction {
        return .{ .arbitrary_float_pow_nintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .ma = ma,
            .b = builders.id(b),
            .sign_of_b = sign_of_b,
            .mresult = mresult,
            .subnormal = subnormal,
            .rounding = rounding,
            .accuracy = accuracy,
        } };
    }

    /// Constructs the `OpLoopControlINTEL` instruction with the required operands.
    pub inline fn OpLoopControlINTEL() Instruction {
        return .{ .loop_control_intel = .{} };
    }

    /// Constructs the `OpLoopControlINTEL` instruction with all operands.
    pub inline fn OpLoopControlINTELFull(loop_control_parameters: anytype) Instruction {
        return .{ .loop_control_intel = .{
            .loop_control_parameters = builders.u32Slice(loop_control_parameters),
        } };
    }

    /// Constructs the `OpAliasDomainDeclINTEL` instruction with the required operands.
    pub inline fn OpAliasDomainDeclINTEL(id_result: anytype) Instruction {
        return .{ .alias_domain_decl_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpAliasScopeDeclINTEL` instruction with the required operands.
    pub inline fn OpAliasScopeDeclINTEL(id_result: anytype, alias_domain: anytype) Instruction {
        return .{ .alias_scope_decl_intel = .{
            .id_result = builders.id(id_result),
            .alias_domain = builders.id(alias_domain),
        } };
    }

    /// Constructs the `OpAliasScopeListDeclINTEL` instruction with the required operands.
    pub inline fn OpAliasScopeListDeclINTEL(id_result: anytype) Instruction {
        return .{ .alias_scope_list_decl_intel = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpAliasScopeListDeclINTEL` instruction with all operands.
    pub inline fn OpAliasScopeListDeclINTELFull(id_result: anytype, alias_scope_1_alias_scope_2: anytype) Instruction {
        return .{ .alias_scope_list_decl_intel = .{
            .id_result = builders.id(id_result),
            .alias_scope_1_alias_scope_2 = builders.idSlice(alias_scope_1_alias_scope_2),
        } };
    }

    /// Constructs the `OpFixedSqrtALTERA` instruction with the required operands.
    pub inline fn OpFixedSqrtALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_sqrt_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedRecipALTERA` instruction with the required operands.
    pub inline fn OpFixedRecipALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_recip_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedRsqrtALTERA` instruction with the required operands.
    pub inline fn OpFixedRsqrtALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_rsqrt_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedSinALTERA` instruction with the required operands.
    pub inline fn OpFixedSinALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_sin_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedCosALTERA` instruction with the required operands.
    pub inline fn OpFixedCosALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_cos_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedSinCosALTERA` instruction with the required operands.
    pub inline fn OpFixedSinCosALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_sin_cos_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedSinPiALTERA` instruction with the required operands.
    pub inline fn OpFixedSinPiALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_sin_pi_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedCosPiALTERA` instruction with the required operands.
    pub inline fn OpFixedCosPiALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_cos_pi_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedSinCosPiALTERA` instruction with the required operands.
    pub inline fn OpFixedSinCosPiALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_sin_cos_pi_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedLogALTERA` instruction with the required operands.
    pub inline fn OpFixedLogALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_log_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpFixedExpALTERA` instruction with the required operands.
    pub inline fn OpFixedExpALTERA(id_result: anytype, id_result_type: anytype, input: anytype, s: u32, i: u32, r_i: u32, q: u32, o: u32) Instruction {
        return .{ .fixed_exp_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
            .s = s,
            .i = i,
            .r_i = r_i,
            .q = q,
            .o = o,
        } };
    }

    /// Constructs the `OpPtrCastToCrossWorkgroupALTERA` instruction with the required operands.
    pub inline fn OpPtrCastToCrossWorkgroupALTERA(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .ptr_cast_to_cross_workgroup_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpCrossWorkgroupCastToPtrALTERA` instruction with the required operands.
    pub inline fn OpCrossWorkgroupCastToPtrALTERA(id_result: anytype, id_result_type: anytype, pointer: anytype) Instruction {
        return .{ .cross_workgroup_cast_to_ptr_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
        } };
    }

    /// Constructs the `OpReadPipeBlockingALTERA` instruction with the required operands.
    pub inline fn OpReadPipeBlockingALTERA(pipe: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .read_pipe_blocking_altera = .{
            .pipe = builders.id(pipe),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpWritePipeBlockingALTERA` instruction with the required operands.
    pub inline fn OpWritePipeBlockingALTERA(pipe: anytype, pointer: anytype, packet_size: anytype, packet_alignment: anytype) Instruction {
        return .{ .write_pipe_blocking_altera = .{
            .pipe = builders.id(pipe),
            .pointer = builders.id(pointer),
            .packet_size = builders.id(packet_size),
            .packet_alignment = builders.id(packet_alignment),
        } };
    }

    /// Constructs the `OpFPGARegALTERA` instruction with the required operands.
    pub inline fn OpFPGARegALTERA(id_result: anytype, id_result_type: anytype, input: anytype) Instruction {
        return .{ .fpga_reg_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .input = builders.id(input),
        } };
    }

    /// Constructs the `OpRayQueryGetRayTMinKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetRayTMinKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_get_ray_t_min_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetRayFlagsKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetRayFlagsKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_get_ray_flags_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionTKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionTKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_tkhr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceCustomIndexKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceCustomIndexKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_custom_index_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceIdKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceIdKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_id_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionInstanceShaderBindingTableRecordOffsetKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionInstanceShaderBindingTableRecordOffsetKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_instance_shader_binding_table_record_offset_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionGeometryIndexKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionGeometryIndexKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_geometry_index_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionPrimitiveIndexKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionPrimitiveIndexKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_primitive_index_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionBarycentricsKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionBarycentricsKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_barycentrics_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionFrontFaceKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionFrontFaceKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_front_face_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionCandidateAABBOpaqueKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionCandidateAABBOpaqueKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_get_intersection_candidate_aabb_opaque_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionObjectRayDirectionKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionObjectRayDirectionKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_object_ray_direction_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionObjectRayOriginKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionObjectRayOriginKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_object_ray_origin_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetWorldRayDirectionKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetWorldRayDirectionKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_get_world_ray_direction_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetWorldRayOriginKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetWorldRayOriginKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype) Instruction {
        return .{ .ray_query_get_world_ray_origin_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionObjectToWorldKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionObjectToWorldKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_object_to_world_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpRayQueryGetIntersectionWorldToObjectKHR` instruction with the required operands.
    pub inline fn OpRayQueryGetIntersectionWorldToObjectKHR(id_result: anytype, id_result_type: anytype, ray_query: anytype, intersection: anytype) Instruction {
        return .{ .ray_query_get_intersection_world_to_object_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ray_query = builders.id(ray_query),
            .intersection = builders.id(intersection),
        } };
    }

    /// Constructs the `OpAtomicFAddEXT` instruction with the required operands.
    pub inline fn OpAtomicFAddEXT(id_result: anytype, id_result_type: anytype, pointer: anytype, memory: anytype, semantics: anytype, value: anytype) Instruction {
        return .{ .atomic_f_add_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpTypeBufferSurfaceINTEL` instruction with the required operands.
    pub inline fn OpTypeBufferSurfaceINTEL(id_result: anytype, access_qualifier: enums.AccessQualifier) Instruction {
        return .{ .type_buffer_surface_intel = .{
            .id_result = builders.id(id_result),
            .access_qualifier = access_qualifier,
        } };
    }

    /// Constructs the `OpTypeStructContinuedINTEL` instruction with the required operands.
    pub inline fn OpTypeStructContinuedINTEL() Instruction {
        return .{ .type_struct_continued_intel = .{} };
    }

    /// Constructs the `OpTypeStructContinuedINTEL` instruction with all operands.
    pub inline fn OpTypeStructContinuedINTELFull(member_0_type_member_1_type: anytype) Instruction {
        return .{ .type_struct_continued_intel = .{
            .member_0_type_member_1_type = builders.idSlice(member_0_type_member_1_type),
        } };
    }

    /// Constructs the `OpConstantCompositeContinuedINTEL` instruction with the required operands.
    pub inline fn OpConstantCompositeContinuedINTEL() Instruction {
        return .{ .constant_composite_continued_intel = .{} };
    }

    /// Constructs the `OpConstantCompositeContinuedINTEL` instruction with all operands.
    pub inline fn OpConstantCompositeContinuedINTELFull(constituents: anytype) Instruction {
        return .{ .constant_composite_continued_intel = .{
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpSpecConstantCompositeContinuedINTEL` instruction with the required operands.
    pub inline fn OpSpecConstantCompositeContinuedINTEL() Instruction {
        return .{ .spec_constant_composite_continued_intel = .{} };
    }

    /// Constructs the `OpSpecConstantCompositeContinuedINTEL` instruction with all operands.
    pub inline fn OpSpecConstantCompositeContinuedINTELFull(constituents: anytype) Instruction {
        return .{ .spec_constant_composite_continued_intel = .{
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpCompositeConstructContinuedINTEL` instruction with the required operands.
    pub inline fn OpCompositeConstructContinuedINTEL() Instruction {
        return .{ .composite_construct_continued_intel = .{} };
    }

    /// Constructs the `OpCompositeConstructContinuedINTEL` instruction with all operands.
    pub inline fn OpCompositeConstructContinuedINTELFull(constituents: anytype) Instruction {
        return .{ .composite_construct_continued_intel = .{
            .constituents = builders.idSlice(constituents),
        } };
    }

    /// Constructs the `OpConvertFToBF16INTEL` instruction with the required operands.
    pub inline fn OpConvertFToBF16INTEL(id_result: anytype, id_result_type: anytype, float_value: anytype) Instruction {
        return .{ .convert_f_to_bf16_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .float_value = builders.id(float_value),
        } };
    }

    /// Constructs the `OpConvertBF16ToFINTEL` instruction with the required operands.
    pub inline fn OpConvertBF16ToFINTEL(id_result: anytype, id_result_type: anytype, b_float16_value: anytype) Instruction {
        return .{ .convert_bf16_to_fintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .b_float16_value = builders.id(b_float16_value),
        } };
    }

    /// Constructs the `OpControlBarrierArriveEXT` instruction with the required operands.
    pub inline fn OpControlBarrierArriveEXT(execution: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .control_barrier_arrive_ext = .{
            .execution = builders.id(execution),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpControlBarrierWaitEXT` instruction with the required operands.
    pub inline fn OpControlBarrierWaitEXT(execution: anytype, memory: anytype, semantics: anytype) Instruction {
        return .{ .control_barrier_wait_ext = .{
            .execution = builders.id(execution),
            .memory = builders.id(memory),
            .semantics = builders.id(semantics),
        } };
    }

    /// Constructs the `OpArithmeticFenceEXT` instruction with the required operands.
    pub inline fn OpArithmeticFenceEXT(id_result: anytype, id_result_type: anytype, target: anytype) Instruction {
        return .{ .arithmetic_fence_ext = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target = builders.id(target),
        } };
    }

    /// Constructs the `OpTaskSequenceCreateALTERA` instruction with the required operands.
    pub inline fn OpTaskSequenceCreateALTERA(id_result: anytype, id_result_type: anytype, function: anytype, pipelined: u32, use_stall_enable_clusters: u32, get_capacity: u32, async_capacity: u32) Instruction {
        return .{ .task_sequence_create_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .function = builders.id(function),
            .pipelined = pipelined,
            .use_stall_enable_clusters = use_stall_enable_clusters,
            .get_capacity = get_capacity,
            .async_capacity = async_capacity,
        } };
    }

    /// Constructs the `OpTaskSequenceAsyncALTERA` instruction with the required operands.
    pub inline fn OpTaskSequenceAsyncALTERA(sequence: anytype) Instruction {
        return .{ .task_sequence_async_altera = .{
            .sequence = builders.id(sequence),
        } };
    }

    /// Constructs the `OpTaskSequenceAsyncALTERA` instruction with all operands.
    pub inline fn OpTaskSequenceAsyncALTERAFull(sequence: anytype, arguments: anytype) Instruction {
        return .{ .task_sequence_async_altera = .{
            .sequence = builders.id(sequence),
            .arguments = builders.idSlice(arguments),
        } };
    }

    /// Constructs the `OpTaskSequenceGetALTERA` instruction with the required operands.
    pub inline fn OpTaskSequenceGetALTERA(id_result: anytype, id_result_type: anytype, sequence: anytype) Instruction {
        return .{ .task_sequence_get_altera = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .sequence = builders.id(sequence),
        } };
    }

    /// Constructs the `OpTaskSequenceReleaseALTERA` instruction with the required operands.
    pub inline fn OpTaskSequenceReleaseALTERA(sequence: anytype) Instruction {
        return .{ .task_sequence_release_altera = .{
            .sequence = builders.id(sequence),
        } };
    }

    /// Constructs the `OpTypeTaskSequenceALTERA` instruction with the required operands.
    pub inline fn OpTypeTaskSequenceALTERA(id_result: anytype) Instruction {
        return .{ .type_task_sequence_altera = .{
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSubgroupBitcastShuffleINTEL` instruction with the required operands.
    pub inline fn OpSubgroupBitcastShuffleINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .subgroup_bitcast_shuffle_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpStochasticRoundFToFINTEL` instruction with the required operands.
    pub inline fn OpStochasticRoundFToFINTEL(id_result: anytype, id_result_type: anytype, value: anytype, seed: anytype) Instruction {
        return .{ .stochastic_round_f_to_fintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .seed = builders.id(seed),
        } };
    }

    /// Constructs the `OpStochasticRoundFToFINTEL` instruction with all operands.
    pub inline fn OpStochasticRoundFToFINTELFull(id_result: anytype, id_result_type: anytype, value: anytype, seed: anytype, next_seed: anytype) Instruction {
        return .{ .stochastic_round_f_to_fintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .seed = builders.id(seed),
            .next_seed = builders.optId(next_seed),
        } };
    }

    /// Constructs the `OpClampStochasticRoundFToSINTEL` instruction with the required operands.
    pub inline fn OpClampStochasticRoundFToSINTEL(id_result: anytype, id_result_type: anytype, value: anytype, seed: anytype) Instruction {
        return .{ .clamp_stochastic_round_f_to_sintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .seed = builders.id(seed),
        } };
    }

    /// Constructs the `OpClampStochasticRoundFToSINTEL` instruction with all operands.
    pub inline fn OpClampStochasticRoundFToSINTELFull(id_result: anytype, id_result_type: anytype, value: anytype, seed: anytype, next_seed: anytype) Instruction {
        return .{ .clamp_stochastic_round_f_to_sintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
            .seed = builders.id(seed),
            .next_seed = builders.optId(next_seed),
        } };
    }

    /// Constructs the `OpSubgroupBlockPrefetchINTEL` instruction with the required operands.
    pub inline fn OpSubgroupBlockPrefetchINTEL(ptr: anytype, num_bytes: anytype) Instruction {
        return .{ .subgroup_block_prefetch_intel = .{
            .ptr = builders.id(ptr),
            .num_bytes = builders.id(num_bytes),
        } };
    }

    /// Constructs the `OpSubgroupBlockPrefetchINTEL` instruction with all operands.
    pub inline fn OpSubgroupBlockPrefetchINTELFull(ptr: anytype, num_bytes: anytype, memory_access: anytype) Instruction {
        return .{ .subgroup_block_prefetch_intel = .{
            .ptr = builders.id(ptr),
            .num_bytes = builders.id(num_bytes),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpSubgroup2DBlockLoadINTEL` instruction with the required operands.
    pub inline fn OpSubgroup2DBlockLoadINTEL(element_size: anytype, block_width: anytype, block_height: anytype, block_count: anytype, src_base_pointer: anytype, memory_width: anytype, memory_height: anytype, memory_pitch: anytype, coordinate: anytype, dst_pointer: anytype) Instruction {
        return .{ .subgroup2_d_block_load_intel = .{
            .element_size = builders.id(element_size),
            .block_width = builders.id(block_width),
            .block_height = builders.id(block_height),
            .block_count = builders.id(block_count),
            .src_base_pointer = builders.id(src_base_pointer),
            .memory_width = builders.id(memory_width),
            .memory_height = builders.id(memory_height),
            .memory_pitch = builders.id(memory_pitch),
            .coordinate = builders.id(coordinate),
            .dst_pointer = builders.id(dst_pointer),
        } };
    }

    /// Constructs the `OpSubgroup2DBlockLoadTransformINTEL` instruction with the required operands.
    pub inline fn OpSubgroup2DBlockLoadTransformINTEL(element_size: anytype, block_width: anytype, block_height: anytype, block_count: anytype, src_base_pointer: anytype, memory_width: anytype, memory_height: anytype, memory_pitch: anytype, coordinate: anytype, dst_pointer: anytype) Instruction {
        return .{ .subgroup2_d_block_load_transform_intel = .{
            .element_size = builders.id(element_size),
            .block_width = builders.id(block_width),
            .block_height = builders.id(block_height),
            .block_count = builders.id(block_count),
            .src_base_pointer = builders.id(src_base_pointer),
            .memory_width = builders.id(memory_width),
            .memory_height = builders.id(memory_height),
            .memory_pitch = builders.id(memory_pitch),
            .coordinate = builders.id(coordinate),
            .dst_pointer = builders.id(dst_pointer),
        } };
    }

    /// Constructs the `OpSubgroup2DBlockLoadTransposeINTEL` instruction with the required operands.
    pub inline fn OpSubgroup2DBlockLoadTransposeINTEL(element_size: anytype, block_width: anytype, block_height: anytype, block_count: anytype, src_base_pointer: anytype, memory_width: anytype, memory_height: anytype, memory_pitch: anytype, coordinate: anytype, dst_pointer: anytype) Instruction {
        return .{ .subgroup2_d_block_load_transpose_intel = .{
            .element_size = builders.id(element_size),
            .block_width = builders.id(block_width),
            .block_height = builders.id(block_height),
            .block_count = builders.id(block_count),
            .src_base_pointer = builders.id(src_base_pointer),
            .memory_width = builders.id(memory_width),
            .memory_height = builders.id(memory_height),
            .memory_pitch = builders.id(memory_pitch),
            .coordinate = builders.id(coordinate),
            .dst_pointer = builders.id(dst_pointer),
        } };
    }

    /// Constructs the `OpSubgroup2DBlockPrefetchINTEL` instruction with the required operands.
    pub inline fn OpSubgroup2DBlockPrefetchINTEL(element_size: anytype, block_width: anytype, block_height: anytype, block_count: anytype, src_base_pointer: anytype, memory_width: anytype, memory_height: anytype, memory_pitch: anytype, coordinate: anytype) Instruction {
        return .{ .subgroup2_d_block_prefetch_intel = .{
            .element_size = builders.id(element_size),
            .block_width = builders.id(block_width),
            .block_height = builders.id(block_height),
            .block_count = builders.id(block_count),
            .src_base_pointer = builders.id(src_base_pointer),
            .memory_width = builders.id(memory_width),
            .memory_height = builders.id(memory_height),
            .memory_pitch = builders.id(memory_pitch),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpSubgroup2DBlockStoreINTEL` instruction with the required operands.
    pub inline fn OpSubgroup2DBlockStoreINTEL(element_size: anytype, block_width: anytype, block_height: anytype, block_count: anytype, src_pointer: anytype, dst_base_pointer: anytype, memory_width: anytype, memory_height: anytype, memory_pitch: anytype, coordinate: anytype) Instruction {
        return .{ .subgroup2_d_block_store_intel = .{
            .element_size = builders.id(element_size),
            .block_width = builders.id(block_width),
            .block_height = builders.id(block_height),
            .block_count = builders.id(block_count),
            .src_pointer = builders.id(src_pointer),
            .dst_base_pointer = builders.id(dst_base_pointer),
            .memory_width = builders.id(memory_width),
            .memory_height = builders.id(memory_height),
            .memory_pitch = builders.id(memory_pitch),
            .coordinate = builders.id(coordinate),
        } };
    }

    /// Constructs the `OpSubgroupMatrixMultiplyAccumulateINTEL` instruction with the required operands.
    pub inline fn OpSubgroupMatrixMultiplyAccumulateINTEL(id_result: anytype, id_result_type: anytype, k_dim: anytype, matrix_a: anytype, matrix_b: anytype, matrix_c: anytype) Instruction {
        return .{ .subgroup_matrix_multiply_accumulate_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .k_dim = builders.id(k_dim),
            .matrix_a = builders.id(matrix_a),
            .matrix_b = builders.id(matrix_b),
            .matrix_c = builders.id(matrix_c),
        } };
    }

    /// Constructs the `OpSubgroupMatrixMultiplyAccumulateINTEL` instruction with all operands.
    pub inline fn OpSubgroupMatrixMultiplyAccumulateINTELFull(id_result: anytype, id_result_type: anytype, k_dim: anytype, matrix_a: anytype, matrix_b: anytype, matrix_c: anytype, matrix_multiply_accumulate_operands: anytype) Instruction {
        return .{ .subgroup_matrix_multiply_accumulate_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .k_dim = builders.id(k_dim),
            .matrix_a = builders.id(matrix_a),
            .matrix_b = builders.id(matrix_b),
            .matrix_c = builders.id(matrix_c),
            .matrix_multiply_accumulate_operands = builders.optBit(enums.MatrixMultiplyAccumulateOperands, matrix_multiply_accumulate_operands),
        } };
    }

    /// Constructs the `OpBitwiseFunctionINTEL` instruction with the required operands.
    pub inline fn OpBitwiseFunctionINTEL(id_result: anytype, id_result_type: anytype, a: anytype, b: anytype, c: anytype, lut_index: anytype) Instruction {
        return .{ .bitwise_function_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .a = builders.id(a),
            .b = builders.id(b),
            .c = builders.id(c),
            .lut_index = builders.id(lut_index),
        } };
    }

    /// Constructs the `OpUntypedVariableLengthArrayINTEL` instruction with the required operands.
    pub inline fn OpUntypedVariableLengthArrayINTEL(id_result: anytype, id_result_type: anytype, element_type: anytype, length: anytype) Instruction {
        return .{ .untyped_variable_length_array_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .element_type = builders.id(element_type),
            .length = builders.id(length),
        } };
    }

    /// Constructs the `OpConditionalExtensionINTEL` instruction with the required operands.
    pub inline fn OpConditionalExtensionINTEL(condition: anytype, name: []const u8) Instruction {
        return .{ .conditional_extension_intel = .{
            .condition = builders.id(condition),
            .name = name,
        } };
    }

    /// Constructs the `OpConditionalEntryPointINTEL` instruction with the required operands.
    pub inline fn OpConditionalEntryPointINTEL(condition: anytype, execution_model: enums.ExecutionModel, entry_point: anytype, name: []const u8) Instruction {
        return .{ .conditional_entry_point_intel = .{
            .condition = builders.id(condition),
            .execution_model = execution_model,
            .entry_point = builders.id(entry_point),
            .name = name,
        } };
    }

    /// Constructs the `OpConditionalEntryPointINTEL` instruction with all operands.
    pub inline fn OpConditionalEntryPointINTELFull(condition: anytype, execution_model: enums.ExecutionModel, entry_point: anytype, name: []const u8, interface: anytype) Instruction {
        return .{ .conditional_entry_point_intel = .{
            .condition = builders.id(condition),
            .execution_model = execution_model,
            .entry_point = builders.id(entry_point),
            .name = name,
            .interface = builders.idSlice(interface),
        } };
    }

    /// Constructs the `OpConditionalCapabilityINTEL` instruction with the required operands.
    pub inline fn OpConditionalCapabilityINTEL(condition: anytype, capability: enums.Capability) Instruction {
        return .{ .conditional_capability_intel = .{
            .condition = builders.id(condition),
            .capability = capability,
        } };
    }

    /// Constructs the `OpSpecConstantTargetINTEL` instruction with the required operands.
    pub inline fn OpSpecConstantTargetINTEL(id_result: anytype, id_result_type: anytype, target: u32) Instruction {
        return .{ .spec_constant_target_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target = target,
        } };
    }

    /// Constructs the `OpSpecConstantTargetINTEL` instruction with all operands.
    pub inline fn OpSpecConstantTargetINTELFull(id_result: anytype, id_result_type: anytype, target: u32, features: anytype) Instruction {
        return .{ .spec_constant_target_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .target = target,
            .features = builders.u32Slice(features),
        } };
    }

    /// Constructs the `OpSpecConstantArchitectureINTEL` instruction with the required operands.
    pub inline fn OpSpecConstantArchitectureINTEL(id_result: anytype, id_result_type: anytype, category: u32, family: u32, opcode: u32, architecture: u32) Instruction {
        return .{ .spec_constant_architecture_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .category = category,
            .family = family,
            .opcode = opcode,
            .architecture = architecture,
        } };
    }

    /// Constructs the `OpSpecConstantCapabilitiesINTEL` instruction with the required operands.
    pub inline fn OpSpecConstantCapabilitiesINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .spec_constant_capabilities_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpSpecConstantCapabilitiesINTEL` instruction with all operands.
    pub inline fn OpSpecConstantCapabilitiesINTELFull(id_result: anytype, id_result_type: anytype, capabilities: anytype) Instruction {
        return .{ .spec_constant_capabilities_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .capabilities = builders.enumSlice(enums.Capability, capabilities),
        } };
    }

    /// Constructs the `OpConditionalCopyObjectINTEL` instruction with the required operands.
    pub inline fn OpConditionalCopyObjectINTEL(id_result: anytype, id_result_type: anytype) Instruction {
        return .{ .conditional_copy_object_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
        } };
    }

    /// Constructs the `OpConditionalCopyObjectINTEL` instruction with all operands.
    pub inline fn OpConditionalCopyObjectINTELFull(id_result: anytype, id_result_type: anytype, condition_0_operand_0_condition_1_operand_1: anytype) Instruction {
        return .{ .conditional_copy_object_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .condition_0_operand_0_condition_1_operand_1 = builders.idSlice(condition_0_operand_0_condition_1_operand_1),
        } };
    }

    /// Constructs the `OpPredicatedLoadINTEL` instruction with the required operands.
    pub inline fn OpPredicatedLoadINTEL(id_result: anytype, id_result_type: anytype, pointer: anytype, predicate: anytype, default_value: anytype) Instruction {
        return .{ .predicated_load_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .predicate = builders.id(predicate),
            .default_value = builders.id(default_value),
        } };
    }

    /// Constructs the `OpPredicatedLoadINTEL` instruction with all operands.
    pub inline fn OpPredicatedLoadINTELFull(id_result: anytype, id_result_type: anytype, pointer: anytype, predicate: anytype, default_value: anytype, memory_access: anytype) Instruction {
        return .{ .predicated_load_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .pointer = builders.id(pointer),
            .predicate = builders.id(predicate),
            .default_value = builders.id(default_value),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpPredicatedStoreINTEL` instruction with the required operands.
    pub inline fn OpPredicatedStoreINTEL(pointer: anytype, object: anytype, predicate: anytype) Instruction {
        return .{ .predicated_store_intel = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .predicate = builders.id(predicate),
        } };
    }

    /// Constructs the `OpPredicatedStoreINTEL` instruction with all operands.
    pub inline fn OpPredicatedStoreINTELFull(pointer: anytype, object: anytype, predicate: anytype, memory_access: anytype) Instruction {
        return .{ .predicated_store_intel = .{
            .pointer = builders.id(pointer),
            .object = builders.id(object),
            .predicate = builders.id(predicate),
            .memory_access = builders.optBit(enums.MemoryAccess, memory_access),
        } };
    }

    /// Constructs the `OpPauseINTEL` instruction with the required operands.
    pub inline fn OpPauseINTEL(clocks: anytype) Instruction {
        return .{ .pause_intel = .{
            .clocks = builders.id(clocks),
        } };
    }

    /// Constructs the `OpGroupIMulKHR` instruction with the required operands.
    pub inline fn OpGroupIMulKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_i_mul_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupFMulKHR` instruction with the required operands.
    pub inline fn OpGroupFMulKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_f_mul_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupBitwiseAndKHR` instruction with the required operands.
    pub inline fn OpGroupBitwiseAndKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_bitwise_and_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupBitwiseOrKHR` instruction with the required operands.
    pub inline fn OpGroupBitwiseOrKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_bitwise_or_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupBitwiseXorKHR` instruction with the required operands.
    pub inline fn OpGroupBitwiseXorKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_bitwise_xor_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupLogicalAndKHR` instruction with the required operands.
    pub inline fn OpGroupLogicalAndKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_logical_and_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupLogicalOrKHR` instruction with the required operands.
    pub inline fn OpGroupLogicalOrKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_logical_or_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpGroupLogicalXorKHR` instruction with the required operands.
    pub inline fn OpGroupLogicalXorKHR(id_result: anytype, id_result_type: anytype, execution: anytype, operation: enums.GroupOperation, x: anytype) Instruction {
        return .{ .group_logical_xor_khr = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .execution = builders.id(execution),
            .operation = operation,
            .x = builders.id(x),
        } };
    }

    /// Constructs the `OpClampConvertFToSINTEL` instruction with the required operands.
    pub inline fn OpClampConvertFToSINTEL(id_result: anytype, id_result_type: anytype, value: anytype) Instruction {
        return .{ .clamp_convert_f_to_sintel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .value = builders.id(value),
        } };
    }

    /// Constructs the `OpRoundFToTF32INTEL` instruction with the required operands.
    pub inline fn OpRoundFToTF32INTEL(id_result: anytype, id_result_type: anytype, float_value: anytype) Instruction {
        return .{ .round_f_to_tf32_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .float_value = builders.id(float_value),
        } };
    }

    /// Constructs the `OpMaskedGatherINTEL` instruction with the required operands.
    pub inline fn OpMaskedGatherINTEL(id_result: anytype, id_result_type: anytype, ptr_vector: anytype, alignment: u32, mask: anytype, fill_empty: anytype) Instruction {
        return .{ .masked_gather_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .ptr_vector = builders.id(ptr_vector),
            .alignment = alignment,
            .mask = builders.id(mask),
            .fill_empty = builders.id(fill_empty),
        } };
    }

    /// Constructs the `OpMaskedScatterINTEL` instruction with the required operands.
    pub inline fn OpMaskedScatterINTEL(input_vector: anytype, ptr_vector: anytype, alignment: u32, mask: anytype) Instruction {
        return .{ .masked_scatter_intel = .{
            .input_vector = builders.id(input_vector),
            .ptr_vector = builders.id(ptr_vector),
            .alignment = alignment,
            .mask = builders.id(mask),
        } };
    }

    /// Constructs the `OpConvertHandleToImageINTEL` instruction with the required operands.
    pub inline fn OpConvertHandleToImageINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_handle_to_image_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertHandleToSamplerINTEL` instruction with the required operands.
    pub inline fn OpConvertHandleToSamplerINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_handle_to_sampler_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpConvertHandleToSampledImageINTEL` instruction with the required operands.
    pub inline fn OpConvertHandleToSampledImageINTEL(id_result: anytype, id_result_type: anytype, operand: anytype) Instruction {
        return .{ .convert_handle_to_sampled_image_intel = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .operand = builders.id(operand),
        } };
    }

    /// Constructs the `OpFDot2MixAcc32VALVE` instruction with the required operands.
    pub inline fn OpFDot2MixAcc32VALVE(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .f_dot2_mix_acc32_valve = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }

    /// Constructs the `OpFDot2MixAcc16VALVE` instruction with the required operands.
    pub inline fn OpFDot2MixAcc16VALVE(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .f_dot2_mix_acc16_valve = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }

    /// Constructs the `OpFDot4MixAcc32VALVE` instruction with the required operands.
    pub inline fn OpFDot4MixAcc32VALVE(id_result: anytype, id_result_type: anytype, vector_1: anytype, vector_2: anytype, accumulator: anytype) Instruction {
        return .{ .f_dot4_mix_acc32_valve = .{
            .id_result_type = builders.id(id_result_type),
            .id_result = builders.id(id_result),
            .vector_1 = builders.id(vector_1),
            .vector_2 = builders.id(vector_2),
            .accumulator = builders.id(accumulator),
        } };
    }
};

test "instruction metadata matches the union tag count" {
    try std.testing.expectEqual(
        @typeInfo(Instruction).@"union".field_types.len,
        opcodes.infos.len,
    );
}
