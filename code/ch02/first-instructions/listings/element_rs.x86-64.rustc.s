# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/ops.rs
element_rs:
        push    rax
        cmp     rdx, rsi
        jae     .LBB0_1
        mov     eax, dword ptr [rdi + 4*rdx]
        pop     rcx
        ret
.LBB0_1:
        lea     rax, [rip + .Lanon.1]
        mov     rdi, rdx
        mov     rdx, rax
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
        ud2
        call    qword ptr [rip + panic_cannot_unwind@GOTPCREL]
.Lanon.1:
        .quad   .Lanon.0
