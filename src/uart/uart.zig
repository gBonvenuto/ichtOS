const uart: *volatile u8 = @ptrFromInt(0x10000000);
const uart_lsr: *volatile u8 = @ptrFromInt(0x10000005);

fn putchar(c: u8) void {
    while ((uart_lsr.* & 0x20) == 0) {}
    uart.* = c;
}

fn readchar() u8 {
    while ((uart_lsr.* & 0x01) == 0) {}
    return uart.*;
}

fn print(str: []const u8) void {
    for (str) |c| {
        putchar(c);
    }
}

// Function compatible with std.logFn interface

const std = @import("std");

pub fn uartLog(
    comptime message_level: std.log.Level,
    comptime _: @EnumLiteral(),
    comptime format: []const u8,
    args: anytype,
) void {
    var buffer: [256]u8 = undefined;
    const lvl_msg = std.fmt.bufPrint(&buffer, "({s}): ", .{message_level.asText()}) catch unreachable;
    print(lvl_msg);

    const message = std.fmt.bufPrint(&buffer, format, args) catch {
        print("[log greater than 256 chars]\n");
        return;
    };
    print(message);
    print("\n");
}
