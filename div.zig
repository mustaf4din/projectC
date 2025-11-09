const std = @import("std");

pub fn div(a: i32, b: i32) i32 {
    return @divExact(a, b);
}

test "div works" {
    try std.testing.expectEqual(1, div(2, 2));
}
