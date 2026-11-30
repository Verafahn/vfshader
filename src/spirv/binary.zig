//! SPIR-V binary header handling and word/byte conversion.

const std = @import("std");
const Allocator = std.mem.Allocator;

/// The SPIR-V magic number stored at the start of every module.
pub const magic: u32 = 0x0723_0203;

/// The SPIR-V version encoded in the module header.
pub const Version = struct {
    /// The major version.
    major: u8 = 1,
    /// The minor version.
    minor: u8 = 3,

    /// Encodes the version into the SPIR-V header word.
    pub inline fn toWord(self: Version) u32 {
        const major_word: u32 = self.major;
        const minor_word: u32 = self.minor;
        return (major_word << 16) | (minor_word << 8);
    }

    /// Decodes a version from a SPIR-V header word.
    pub inline fn fromWord(word: u32) Version {
        return .{
            .major = @truncate(word >> 16),
            .minor = @truncate(word >> 8),
        };
    }
};

/// The parsed content of a SPIR-V module header.
pub const Header = struct {
    /// The module version.
    version: Version,
    /// The tool that generated the module.
    generator: u32,
    /// The upper bound of result identifiers.
    bound: u32,
    /// Reserved for future use.
    schema: u32,
};

/// Errors produced while reading or writing SPIR-V binaries.
pub const Error = error{
    /// The module does not start with the SPIR-V magic number.
    InvalidMagic,
    /// The module version is not supported.
    UnsupportedVersion,
    /// The byte length is not a multiple of four.
    InvalidByteLength,
    /// The module is too short to contain a complete header.
    TruncatedHeader,
    /// An instruction word count is zero or exceeds the remaining input.
    InvalidInstructionLength,
};

/// Validates and parses `words` as a SPIR-V module header.
pub fn readHeader(words: []const u32) Error!Header {
    if (words.len < 5) return error.TruncatedHeader;
    if (words[0] != magic) return error.InvalidMagic;
    const version = Version.fromWord(words[1]);
    if (version.major != 1) return error.UnsupportedVersion;
    return .{
        .version = version,
        .generator = words[2],
        .bound = words[3],
        .schema = words[4],
    };
}

/// Converts a little-endian SPIR-V binary into 32-bit words.
pub fn wordsFromBytes(allocator: Allocator, bytes: []const u8) (Error || Allocator.Error)![]u32 {
    if (bytes.len % 4 != 0) return error.InvalidByteLength;
    const words = try allocator.alloc(u32, bytes.len / 4);
    for (words, 0..) |*word, index| {
        word.* = std.mem.readInt(u32, bytes[index * 4 ..][0..4], .little);
    }
    return words;
}

/// Converts SPIR-V words into a little-endian binary.
pub fn bytesFromWords(allocator: Allocator, words: []const u32) Allocator.Error![]u8 {
    const bytes = try allocator.alloc(u8, words.len * 4);
    for (words, 0..) |word, index| {
        std.mem.writeInt(u32, bytes[index * 4 ..][0..4], word, .little);
    }
    return bytes;
}
