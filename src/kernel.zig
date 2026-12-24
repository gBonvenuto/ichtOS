const std = @import("std");
const uart = @import("uart/uart.zig");

// Setting up panic
pub const panic = @import("panic.zig").panic;

// Setting up log to uart
pub const std_options: std.Options = .{ .logFn = uart.uartLog};

export fn kmain() callconv(.c) noreturn {
    std.log.info("Hello from log {d}", .{100});
    @panic("Panico!");
    // while (true) {
    // }
}
