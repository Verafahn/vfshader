//! Entry point for the exhaustive generated constructor tests.
//!
//! Run with `zig build test-exhaustive`. The tests are kept out of the default
//! suite because instantiating every constructor requires several gigabytes of
//! compiler memory.

test {
    _ = @import("generated/constructor_tests.zig");
}
