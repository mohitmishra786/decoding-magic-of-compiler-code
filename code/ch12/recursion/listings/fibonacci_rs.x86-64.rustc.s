# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/recursion.rs
fibonacci_rs:
        push    rbp
        push    r14
        push    rbx
        mov     ebx, edi
        xor     ebp, ebp
        cmp     edi, 2
        jb      .LBB0_3
        xor     ebp, ebp
        mov     r14, qword ptr [rip + fibonacci_rs@GOTPCREL]
.LBB0_2:
        lea     edi, [rbx - 1]
        call    r14
        add     ebx, -2
        add     ebp, eax
        cmp     ebx, 1
        ja      .LBB0_2
.LBB0_3:
        add     ebp, ebx
        mov     eax, ebp
        pop     rbx
        pop     r14
        pop     rbp
        ret
