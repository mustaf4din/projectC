const std = @import("std");
const div = @import("div.zig");
const mult = @import("mult.zig");

test "math test" {
    std.testing.refAllDecls(div);
    std.testing.refAllDecls(mult);
}
