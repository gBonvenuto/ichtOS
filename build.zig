const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{ .default_target = .{
        .cpu_arch = .riscv64,
        .os_tag = .freestanding,
        .ofmt = .elf,
    } });
    const optimize = b.standardOptimizeOption(.{
        .preferred_optimize_mode = .Debug,
    });

    const exe = b.addExecutable(.{
        .name = "ichtOS_2",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/kernel.zig"),
            .target = target,
            .optimize = optimize,
            .code_model = .medany,
            .imports = &.{},
            .link_libc = false,
            .link_libcpp = false,
            .omit_frame_pointer = false,
        }),
    });
    exe.entry = .disabled;
    // exe.bundle_compiler_rt = false;
    exe.root_module.addAssemblyFile(b.path("src/entry.S"));
    exe.setLinkerScript(b.path("src/linker.ld"));

    // This declares intent for the executable to be installed into the
    // install prefix when running `zig build` (i.e. when executing the default
    // step). By default the install prefix is `zig-out/` but can be overridden
    // by passing `--prefix` or `-p`.
    b.installArtifact(exe);

    // This creates a top level step. Top level steps have a name and can be
    // invoked by name when running `zig build` (e.g. `zig build run`).
    // This will evaluate the `run` step rather than the default step.
    // For a top level step to actually do something, it must depend on other
    // steps (e.g. a Run step, as we will see in a moment).
    const run_step = b.step("run", "Run the app");

    // const run_cmd = b.addInstallArtifact(exe);
    // run_step.dependOn(&run_cmd.step);
    const qemu_cmd = b.addSystemCommand(&[_][]const u8{
        "qemu-system-riscv64",
        "-machine",
        "virt",
        "-bios",
        "none",
        "-kernel",
        std.mem.concat(b.allocator, u8, &.{b.install_path, "/bin/ichtOS_2"}) catch unreachable,
        "-serial",
        "mon:stdio",
        "-nographic",
    });
    qemu_cmd.step.dependOn(b.getInstallStep());
    run_step.dependOn(&qemu_cmd.step);

    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });

    const run_exe_tests = b.addRunArtifact(exe_tests);

    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_exe_tests.step);
}
