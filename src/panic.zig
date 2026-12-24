const std = @import("std");
const builtin = std.builtin;

var panicked = false;
pub fn panic(msg: []const u8, _: ?*builtin.StackTrace, _: ?usize) noreturn {
    @branchHint(.cold); // This tells the compiler that this functinon will probably
    // never be reached

    // This is called when a panic occurs inside the panic
    if (panicked) {
        std.log.err("Double Panic, halting...", .{});
        while (true) {}
    }
    panicked = true;

    // TODO: When interrupts are enabled, we should disable them here

    // TODO: criar um log.err
    std.log.err("===== Panic =====", .{});
    std.log.err("Tip: you can use addr2line if you have the .elf file available", .{});

    std.log.err("{s}\n\n", .{msg});

    captureCurrentStackTrace();

    while (true) {}
}

extern var stack_bottom: u8;
extern var stack_top: u8;

// Since Zig's captureCurrentStackTrace requires advanced features that my
// OS does'nt have, I decided to implement my own stack strace walker
noinline fn captureCurrentStackTrace() void {
    const stack_end = @intFromPtr(&stack_top);
    const stack_start = @intFromPtr(&stack_bottom);
    var fp = @frameAddress();

    for (0..32) |_| {
        if (fp == 0) break; // We got to entry.S

        if (
        // If the frame pointer points to an adress lower than
        // it should be
        fp < stack_start + 16
            // If the frame pointer points to an address bigger than the stack
        or fp > stack_end
            // If the frame pointer points to an address not 16 bytes aligned
        or fp % 16 != 0) {
            break;
        }

        const previous_fp: *const usize = @ptrFromInt(fp - 16);
        const return_address: *const usize = @ptrFromInt(fp - 8);

        const next_fp = previous_fp.*;
        const ra = return_address.*;

        if (ra == 0) break;
        std.log.err("frame: 0x{X}", .{ra - 1});

        if (next_fp == 0) break;

        if (next_fp <= fp or next_fp > stack_end) break;

        fp = next_fp;
    }
}
