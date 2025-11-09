const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    _ = b.addModule("div", .{
        .target = target,
        .optimize = optimize,
        .root_source_file = b.path("div.zig"),
    });

    _ = b.addModule("mult", .{
        .target = target,
        .optimize = optimize,
        .root_source_file = b.path("mult.zig"),
    });

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .root_source_file = b.path("math-test.zig"),
    });

    {
        // setup tests
        const mathTest = b.addTest(.{
            .name = "math-test",
            .root_module = mod,
        });
        b.installArtifact(mathTest);

        const test_cmd = b.addRunArtifact(mathTest);
        test_cmd.step.dependOn(b.getInstallStep());
        const test_step = b.step("test", "Run the tests");
        test_step.dependOn(&test_cmd.step);
    }
}
