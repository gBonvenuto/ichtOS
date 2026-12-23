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

export fn kmain() callconv(.c) noreturn {
    print("Hello World!");
    while (true) {
        putchar(readchar());
    }
}
