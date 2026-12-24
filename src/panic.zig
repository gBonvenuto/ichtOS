const std = @import("std");
const builtin = std.builtin;

var panicked = false;
pub fn panic(msg: []const u8, _: ?*builtin.StackTrace, _: ?usize) noreturn {
    @branchHint(.cold); // This tells the compiler that this functinon will probably 
                       // never be reached
    const ra = @returnAddress();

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
    std.log.err("{s}", .{msg});
    std.log.err("0x{X}", .{ra});

    while (true) {}
}
