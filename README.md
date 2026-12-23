This is my second attempt at making a RISC-V OS.

If you are curious about my first attempt, [this is the old repo](https://github.com/gBonvenuto/my_first_OS).

**Main objective: create a learnable RISC-V Operating System using Zig.**

- [RISC-V](https://en.wikipedia.org/wiki/RISC-V) is a simple and readable ISA. I'm using it for two reasons
    - It's the ISA I learned in college
    - It's open, I believe a lot of new hardware will use RISC-V in the future 
    (see [Tenstorrent](https://tenstorrent.com/) as an example).
- [Zig](https://ziglang.org/) is not a simple language, but it is also very readable
    - It's safer than C and C++, but doesn't take safety to an extreme like Rust
    - Its syntax is similar enough to C so that any C developer can easily read Zig
        - And although it has many of C++ features, they don't make the code 
        foreign to an experienced C developer
    - I really enjoy exploring comptime features
    - It has a builtin cross-compiler, which is very good for OS development
    - By far it's the language I find the most fun to code in during my free time

The following objectives can change by adding, removing or changing priority 
order. But they serve as mile stones for accountability and not losing focus:

- [~] Booting via GRUB and writings Hello World in uart
    - Not GRUB yet, but i don't think it's a priority
    - [x] `zig build run`
- [ ] Page Allocator
- [ ] Malloc
- [ ] Mini shell
- [ ] Threads

_I also intend to build a fork of Zig's std so that its Linux features also work
on my own OS (such as print abstractions and allocators). But it's just an idea_
