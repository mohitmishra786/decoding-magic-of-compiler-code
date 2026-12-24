# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/bounds.rs
contains_rs:
        push    rax
        cmp     edi, 40
        ja      .LBB0_2
        mov     eax, edi
        movabs  rcx, 1100586419200
        bt      rcx, rax
        jae     .LBB0_2
        mov     al, 1
        pop     rcx
        ret
.LBB0_2:
        lea     rdx, [rip + .Lanon.1]
        mov     edi, 4
        mov     esi, 4
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
        ud2
        call    qword ptr [rip + panic_cannot_unwind@GOTPCREL]
.Lanon.1:
        .quad   .Lanon.0
