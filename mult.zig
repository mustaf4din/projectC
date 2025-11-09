const std = @import("std");

pub fn mult(a: i32, b: i32) i32 {
    return a * b;
}

test "mult works" {
    try std.testing.expectEqual(4, mult(2, 2));
}
