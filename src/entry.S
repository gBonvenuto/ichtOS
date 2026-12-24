.section .init

.option norvc

.type start, @function
.global start
start:
    .cfi_startproc

# Setting up global pointer according to
# the manual
    .option push
    .option norelax
    la gp, global_pointer
    .option pop

    csrw satp, zero
    la sp, stack_top

    # Frame pointer deve ser inicializado com zero no boot
    # indica ao StackTrace que chegou ao final
    li fp, 0

    la t5, bss_start
    la t6, bss_end

# Clearing bss
    bss_clear:
        sd zero, (t5)
        addi t5, t5, 8
        bltu t5, t6, bss_clear

    la t0, kmain

# Any exception goes to kmain?
# I need to understand what this does later
# when dealing with exceptions
    csrw mepc, t0

    tail kmain

    .cfi_endproc
.end
