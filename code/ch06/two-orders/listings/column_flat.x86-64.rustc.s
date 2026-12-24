# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/walk.rs
column_flat:
        push    rax
        test    rdx, rdx
        je      .LBB1_10
        mov     r8, rdx
        mov     rax, rsi
        or      rax, rdx
        shr     rax, 32
        je      .LBB1_2
        mov     rax, rsi
        xor     edx, edx
        div     r8
        sub     rsi, rdx
        xorps   xmm0, xmm0
        cmp     r8, rsi
        jbe     .LBB1_5
        jmp     .LBB1_8
.LBB1_2:
        mov     eax, esi
        xor     edx, edx
        div     r8d
        sub     rsi, rdx
        xorps   xmm0, xmm0
        cmp     r8, rsi
        ja      .LBB1_8
.LBB1_5:
        cmp     rcx, r8
        jae     .LBB1_9
        lea     rax, [rdi + 4*rcx]
        lea     rcx, [4*r8]
.LBB1_7:
        sub     rsi, r8
        addss   xmm0, dword ptr [rax]
        add     rax, rcx
        cmp     r8, rsi
        jbe     .LBB1_7
.LBB1_8:
        pop     rax
        ret
.LBB1_10:
        lea     rdi, [rip + .Lanon.0]
        lea     rdx, [rip + .Lanon.2]
        mov     esi, 55
        call    qword ptr [rip + panic_fmt@GOTPCREL]
.LBB1_9:
        lea     rdx, [rip + .Lanon.3]
        mov     rdi, rcx
        mov     rsi, r8
        call    qword ptr [rip + panic_bounds_check@GOTPCREL]
.Lanon.2:
        .quad   .Lanon.1
.Lanon.3:
        .quad   .Lanon.1
