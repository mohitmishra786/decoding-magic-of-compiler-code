# rustc 1.100.1, x86-64
# rustc --crate-type=lib --emit=asm -O \
#   -C llvm-args=-x86-asm-syntax=intel rust/sum.rs
sum_algebraic_rs:
        test    rsi, rsi
        je      .LBB0_1
        lea     rcx, [4*rsi]
        add     rcx, -4
        xorps   xmm0, xmm0
        mov     rax, rdi
        cmp     rcx, 28
        jb      .LBB0_7
        shr     rcx, 2
        inc     rcx
        mov     rdx, rcx
        and     rdx, -8
        lea     rax, [rdi + 4*rdx]
        xorps   xmm0, xmm0
        xor     r8d, r8d
        xorps   xmm1, xmm1
.LBB0_5:
        movups  xmm2, xmmword ptr [rdi + 4*r8]
        addps   xmm1, xmm2
        movups  xmm2, xmmword ptr [rdi + 4*r8 + 16]
        addps   xmm0, xmm2
        add     r8, 8
        cmp     rdx, r8
        jne     .LBB0_5
        addps   xmm0, xmm1
        movaps  xmm1, xmm0
        unpckhpd xmm1, xmm0
        addps   xmm1, xmm0
        movaps  xmm0, xmm1
        shufps  xmm0, xmm1, 85
        addss   xmm0, xmm1
        cmp     rcx, rdx
        je      .LBB0_2
.LBB0_7:
        lea     rcx, [rdi + 4*rsi]
.LBB0_8:
        addss   xmm0, dword ptr [rax]
        add     rax, 4
        cmp     rax, rcx
        jne     .LBB0_8
.LBB0_2:
        ret
.LBB0_1:
        xorps   xmm0, xmm0
        ret
