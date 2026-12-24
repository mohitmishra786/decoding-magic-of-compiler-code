# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/div.rs
div_any_rs:
        push    rax
        test    esi, esi
        je      .LBB1_4
        mov     eax, esi
        not     eax
        lea     ecx, [rdi - 2147483648]
        or      ecx, eax
        je      .LBB1_6
        mov     eax, edi
        cdq
        idiv    esi
        pop     rcx
        ret
.LBB1_4:
        lea     rdi, [rip + .Lanon.1]
        call    qword ptr [rip + panic_const_div_by_zero@GOTPCREL]
        jmp     .LBB1_5
.LBB1_6:
        lea     rdi, [rip + .Lanon.1]
        call    qword ptr [rip + panic_const_div_overflow@GOTPCREL]
.LBB1_5:
        ud2
        call    qword ptr [rip + panic_cannot_unwind@GOTPCREL]
.Lanon.1:
        .quad   .Lanon.0
