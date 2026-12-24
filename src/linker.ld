ENTRY(start);

. = 0x80000000;

SECTIONS {
    .text : ALIGN(4K) {
        *(.init);
        *(.text);
    }

    .bss : ALIGN(4K) {
        PROVIDE(bss_start = .);
        *(.bss);
        . = ALIGN(16);
        PROVIDE(stack_bottom = .);
        . += 4096;
        PROVIDE(stack_top = .);
        . += 4096;
        PROVIDE(global_pointer = .);
        PROVIDE(bss_end = .);
    }
    .rodata : ALIGN(4K) {
        *(.rodata);
    }
    .data : ALIGN(4K) {
        *(.data);
    }
}
