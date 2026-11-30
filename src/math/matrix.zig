//! Column-major matrix and vector math built on `@Vector`.
//!
//! A matrix is stored as one flat `@Vector(M * N, T)` in column-major order.
//! Vectors are matrices with one column; there is no separate vector type.

const std = @import("std");
const target = @import("../spirv/target.zig");
const spirv_asm = @import("../spirv/asm.zig");

/// Returns a column-major matrix type with `M` rows and `N` columns.
///
/// # Arguments
/// - `T`: The scalar type. Must be an integer or floating-point type.
/// - `M`: The number of rows.
/// - `N`: The number of columns.
///
/// # Return
/// A struct whose `data` field contains `M * N` scalar values in column-major
/// order.
///
/// # Note
/// Use [`Vector`] when a vector is desired. A vector is a matrix with one
/// column, not a distinct type.
pub fn Matrix(comptime T: type, comptime M: comptime_int, comptime N: comptime_int) type {
    if (M <= 0 or N <= 0) @compileError("Matrix dimensions must be positive");
    if (!isConcreteNumeric(T)) @compileError("Matrix scalar type must be a concrete integer or floating-point type");
    const element_total = M * N;

    return struct {
        /// The scalar type of the matrix.
        pub const scalar_type = T;
        /// The number of rows.
        pub const rows = M;
        /// The number of columns.
        pub const columns = N;
        /// The number of scalar elements.
        pub const element_count = element_total;
        /// Marker used to identify matrix types.
        pub const is_vfshader_matrix = true;

        /// The matrix data in column-major order.
        data: @Vector(element_total, T),

        /// Creates a matrix from flat column-major data.
        pub inline fn fromData(data: @Vector(element_total, T)) @This() {
            return .{ .data = data };
        }

        /// Creates a matrix with every element set to zero.
        pub inline fn zero() @This() {
            return .{ .data = @splat(0) };
        }

        /// Creates a matrix with every element set to `value`.
        pub inline fn splat(value: T) @This() {
            return .{ .data = @splat(value) };
        }

        /// Creates a matrix from a column array.
        pub inline fn fromColumns(columns_array: [N]@Vector(M, T)) @This() {
            return .{ .data = @bitCast(columns_array) };
        }

        /// Creates an identity matrix.
        ///
        /// # CompileError
        /// The matrix must be square.
        pub inline fn identity() @This() {
            if (M != N) @compileError("identity requires a square matrix");
            var result: @Vector(element_total, T) = undefined;
            inline for (0..M) |row_index| {
                inline for (0..N) |column_index| {
                    result[row_index + column_index * M] = if (row_index == column_index) 1 else 0;
                }
            }
            return .{ .data = result };
        }

        /// Returns the element at `row`, `column`.
        pub inline fn at(self: @This(), row_index: usize, column_index: usize) T {
            const values: *const [M * N]T = @ptrCast(&self.data);
            return values[row_index + column_index * M];
        }

        /// Sets the element at `row`, `column`.
        pub inline fn set(self: *@This(), row_index: usize, column_index: usize, value: T) void {
            const values: *[M * N]T = @ptrCast(&self.data);
            values[row_index + column_index * M] = value;
        }

        /// Returns the column at `index`.
        pub inline fn column(self: @This(), index: usize) @Vector(M, T) {
            var result: [M]T = undefined;
            inline for (0..M) |row_index| {
                result[row_index] = self.data[row_index + index * M];
            }
            return result;
        }

        /// Returns the row at `index`.
        pub inline fn row(self: @This(), index: usize) @Vector(N, T) {
            var result: [N]T = undefined;
            inline for (0..N) |column_index| {
                result[column_index] = self.data[index + column_index * M];
            }
            return result;
        }

        /// Returns all columns as an array.
        pub inline fn columnsArray(self: @This()) [N]@Vector(M, T) {
            var result: [N]@Vector(M, T) = undefined;
            inline for (0..N) |index| {
                result[index] = self.column(index);
            }
            return result;
        }

        /// Returns the sum of two matrices.
        pub inline fn add(self: @This(), other: @This()) @This() {
            if (comptime canUseVectorAsm(T, element_count)) {
                if (comptime target.isSpirv()) {
                    return .{ .data = spirv_asm.fAdd(self.data, other.data) };
                }
            }
            return .{ .data = self.data + other.data };
        }

        /// Returns the difference of two matrices.
        pub inline fn sub(self: @This(), other: @This()) @This() {
            if (comptime canUseVectorAsm(T, element_count)) {
                if (comptime target.isSpirv()) {
                    return .{ .data = spirv_asm.fSub(self.data, other.data) };
                }
            }
            return .{ .data = self.data - other.data };
        }

        /// Returns the matrix scaled by `factor`.
        pub inline fn scale(self: @This(), factor: T) @This() {
            if (comptime canUseVectorAsm(T, element_count)) {
                if (comptime target.isSpirv()) {
                    return .{ .data = spirv_asm.vectorTimesScalar(self.data, factor) };
                }
            }
            return .{ .data = self.data * @as(@Vector(element_total, T), @splat(factor)) };
        }

        /// Multiplies this matrix by `rhs`.
        ///
        /// # Arguments
        /// - `rhs`: A scalar, a matrix, a vector, or a flat `@Vector`.
        ///
        /// # Return
        /// - A matrix when `rhs` is a matrix.
        /// - A vector when `rhs` is one of this library's vectors.
        /// - `@Vector(M, T)` when `rhs` is a raw `@Vector(N, T)`.
        /// - A scaled matrix when `rhs` is a scalar.
        ///
        /// # CompileError
        /// The dimensions of `rhs` must be compatible with this matrix.
        ///
        /// # Note
        /// This is the only matrix operation that accepts `anytype`; all other
        /// operations use explicit types.
        pub fn mul(self: @This(), rhs: anytype) MulResult(@TypeOf(rhs)) {
            const Rhs = @TypeOf(rhs);
            if (comptime isNumeric(Rhs)) {
                return self.scale(toScalar(rhs));
            }
            if (comptime isMatrixType(Rhs)) {
                return self.mulMatrix(rhs);
            }
            return self.mulVector(rhs);
        }

        /// Returns the result type of [`mul`] for `Rhs`.
        pub fn MulResult(comptime Rhs: type) type {
            if (comptime isNumeric(Rhs)) return @This();
            if (comptime isMatrixType(Rhs)) {
                if (Rhs.scalar_type != T) @compileError("Matrix scalar types must match");
                if (Rhs.rows != N) @compileError("Matrix multiplication dimension mismatch");
                return Matrix(T, M, Rhs.columns);
            }
            if (comptime isVectorType(Rhs)) {
                const info = @typeInfo(Rhs).vector;
                if (info.child != T) @compileError("Matrix and vector scalar types must match");
                if (info.len != N) @compileError("Matrix and vector dimensions must match");
                return @Vector(M, T);
            }
            @compileError("Matrix.mul expects a scalar, matrix, or vector");
        }

        /// Returns the transpose of this matrix.
        pub fn transpose(self: @This()) Matrix(T, N, M) {
            var result: @Vector(N * M, T) = undefined;
            inline for (0..N) |row_index| {
                inline for (0..M) |column_index| {
                    result[row_index + column_index * N] = self.at(column_index, row_index);
                }
            }
            return .{ .data = result };
        }

        /// Returns the dot product of two vectors.
        ///
        /// # CompileError
        /// This method is only defined for vectors (`N == 1`).
        pub fn dot(self: @This(), other: @This()) T {
            if (N != 1) @compileError("dot is only defined for vectors");
            return dotVectors(M, self.data, other.data);
        }

        /// Returns the Euclidean length of a vector.
        ///
        /// # CompileError
        /// This method requires a vector of floating-point scalars.
        pub fn length(self: @This()) T {
            if (N != 1) @compileError("length is only defined for vectors");
            if (comptime !isFloat(T)) @compileError("length requires a floating-point vector");
            return @sqrt(self.dot(self));
        }

        /// Returns the normalized version of a vector.
        ///
        /// # CompileError
        /// This method requires a vector of floating-point scalars.
        pub fn normalize(self: @This()) @This() {
            if (N != 1) @compileError("normalize is only defined for vectors");
            const length_value = self.length();
            return self.scale(@as(T, 1) / length_value);
        }

        /// Returns the cross product of two three-component vectors.
        ///
        /// # CompileError
        /// This method requires a vector with exactly three components.
        pub fn cross(self: @This(), other: @This()) @This() {
            if (N != 1 or M != 3) @compileError("cross requires two three-component vectors");
            return .{ .data = .{
                self.data[1] * other.data[2] - self.data[2] * other.data[1],
                self.data[2] * other.data[0] - self.data[0] * other.data[2],
                self.data[0] * other.data[1] - self.data[1] * other.data[0],
            } };
        }

        /// Returns the determinant of a square matrix.
        ///
        /// # CompileError
        /// The matrix must be square, at most 4 by 4, and have a signed or
        /// floating-point scalar type.
        pub fn determinant(self: @This()) T {
            if (M != N) @compileError("determinant requires a square matrix");
            if (M > 4) @compileError("determinant is only implemented for matrices up to 4 by 4");
            if (comptime !isFloat(T) and @typeInfo(T).int.signedness == .unsigned) {
                @compileError("determinant requires a signed or floating-point matrix");
            }
            return determinantRecursive(M, self);
        }

        /// Returns the inverse of a square matrix, or `null` when it is
        /// singular.
        ///
        /// # CompileError
        /// The matrix must be square, at most 4 by 4, and have a
        /// floating-point scalar type.
        pub fn inverse(self: @This()) ?@This() {
            if (M != N) @compileError("inverse requires a square matrix");
            if (M > 4) @compileError("inverse is only implemented for matrices up to 4 by 4");
            if (comptime !isFloat(T)) @compileError("inverse requires a floating-point matrix");
            return inverseGauss(self);
        }

        fn determinantRecursive(comptime Size: comptime_int, matrix: @This()) T {
            if (Size == 1) return matrix.at(0, 0);
            var result: T = 0;
            var sign: T = 1;
            for (0..Size) |column_index| {
                var minor: [Size - 1][Size - 1]T = undefined;
                for (1..Size) |row_index| {
                    var minor_column: usize = 0;
                    for (0..Size) |source_column| {
                        if (source_column == column_index) continue;
                        minor[row_index - 1][minor_column] = matrix.at(row_index, source_column);
                        minor_column += 1;
                    }
                }
                result += sign * matrix.at(0, column_index) * determinantElements(Size - 1, minor);
                sign = -sign;
            }
            return result;
        }

        fn determinantElements(comptime Size: comptime_int, matrix: [Size][Size]T) T {
            if (Size == 1) return matrix[0][0];
            var result: T = 0;
            var sign: T = 1;
            for (0..Size) |column_index| {
                var minor: [Size - 1][Size - 1]T = undefined;
                for (1..Size) |row_index| {
                    var minor_column: usize = 0;
                    for (0..Size) |source_column| {
                        if (source_column == column_index) continue;
                        minor[row_index - 1][minor_column] = matrix[row_index][source_column];
                        minor_column += 1;
                    }
                }
                result += sign * matrix[0][column_index] * determinantElements(Size - 1, minor);
                sign = -sign;
            }
            return result;
        }

        fn inverseGauss(self: @This()) ?@This() {
            var left: [M][M]T = undefined;
            var right: [M][M]T = undefined;
            for (0..M) |row_index| {
                for (0..M) |column_index| {
                    left[row_index][column_index] = self.at(row_index, column_index);
                    right[row_index][column_index] = if (row_index == column_index) 1 else 0;
                }
            }

            for (0..M) |column_index| {
                var pivot_row = column_index;
                while (pivot_row < M and left[pivot_row][column_index] == 0) : (pivot_row += 1) {}
                if (pivot_row == M) return null;
                if (pivot_row != column_index) {
                    std.mem.swap([M]T, &left[pivot_row], &left[column_index]);
                    std.mem.swap([M]T, &right[pivot_row], &right[column_index]);
                }

                const pivot = left[column_index][column_index];
                for (0..M) |entry| {
                    left[column_index][entry] /= pivot;
                    right[column_index][entry] /= pivot;
                }

                for (0..M) |row_index| {
                    if (row_index == column_index) continue;
                    const factor = left[row_index][column_index];
                    for (0..M) |entry| {
                        left[row_index][entry] -= factor * left[column_index][entry];
                        right[row_index][entry] -= factor * right[column_index][entry];
                    }
                }
            }

            var data: [M * M]T = undefined;
            for (0..M) |row_index| {
                for (0..M) |column_index| {
                    data[row_index + column_index * M] = right[row_index][column_index];
                }
            }
            return .{ .data = data };
        }

        /// Compares two matrices for exact equality.
        pub inline fn eql(self: @This(), other: @This()) bool {
            return @reduce(.And, self.data == other.data);
        }

        fn mulMatrix(self: @This(), rhs: anytype) MulResult(@TypeOf(rhs)) {
            const Rhs = @TypeOf(rhs);
            @setEvalBranchQuota(100_000);
            var result_columns: [Rhs.columns]@Vector(M, T) = undefined;
            inline for (0..Rhs.columns) |column_index| {
                var result_column: [M]T = undefined;
                inline for (0..M) |row_index| {
                    result_column[row_index] = dotVectors(N, self.row(row_index), rhs.column(column_index));
                }
                result_columns[column_index] = result_column;
            }
            return .{ .data = @bitCast(result_columns) };
        }

        fn mulVector(self: @This(), rhs: anytype) @Vector(M, T) {
            const Rhs = @TypeOf(rhs);
            const info = @typeInfo(Rhs).vector;
            if (info.child != T) @compileError("Matrix and vector scalar types must match");
            if (info.len != N) @compileError("Matrix and vector dimensions must match");
            var result: [M]T = undefined;
            inline for (0..M) |row_index| {
                result[row_index] = dotVectors(N, self.row(row_index), rhs);
            }
            return @bitCast(result);
        }

        fn toScalar(value: anytype) T {
            return switch (@typeInfo(T)) {
                .float => switch (@typeInfo(@TypeOf(value))) {
                    .comptime_int, .int => @floatFromInt(value),
                    .comptime_float, .float => @floatCast(value),
                    else => @compileError("Expected a numeric scalar"),
                },
                .int => switch (@typeInfo(@TypeOf(value))) {
                    .comptime_int, .int => @intCast(value),
                    else => @compileError("Expected an integer scalar"),
                },
                else => unreachable,
            };
        }
    };
}

/// Returns a vector type with `M` components.
///
/// # Arguments
/// - `T`: The scalar type.
/// - `M`: The number of components.
///
/// # Return
/// `Matrix(T, M, 1)`. A vector is not a distinct type.
pub inline fn Vector(comptime T: type, comptime M: comptime_int) type {
    return Matrix(T, M, 1);
}

fn dotVectors(comptime N: comptime_int, a: anytype, b: @TypeOf(a)) ScalarOf(@TypeOf(a)) {
    const T = ScalarOf(@TypeOf(a));
    if (comptime isFloatAsmCompatible(T) and N >= 2 and N <= 4 and target.isSpirv()) {
        return spirv_asm.dot(a, b);
    }
    var sum: T = 0;
    inline for (0..N) |index| {
        sum += a[index] * b[index];
    }
    return sum;
}

fn ScalarOf(comptime T: type) type {
    return switch (@typeInfo(T)) {
        .vector => |info| info.child,
        else => @compileError("Expected a vector type"),
    };
}

fn isMatrixType(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .@"struct" => blk: {
            if (!@hasDecl(T, "is_vfshader_matrix")) break :blk false;
            break :blk T.is_vfshader_matrix;
        },
        else => false,
    };
}

fn isVectorType(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .vector => true,
        else => false,
    };
}

fn isNumeric(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .int, .comptime_int, .float, .comptime_float => true,
        else => false,
    };
}

fn isConcreteNumeric(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .int, .float => true,
        else => false,
    };
}

fn isFloat(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .float => true,
        else => false,
    };
}

fn canUseVectorAsm(comptime T: type, comptime length: comptime_int) bool {
    return isFloatAsmCompatible(T) and length >= 2 and length <= 4;
}

fn isFloatAsmCompatible(comptime T: type) bool {
    return switch (@typeInfo(T)) {
        .float => |info| info.bits == 32 or info.bits == 64,
        else => false,
    };
}
