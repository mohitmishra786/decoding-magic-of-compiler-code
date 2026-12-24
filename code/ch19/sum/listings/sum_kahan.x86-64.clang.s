# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sum.c
sum_kahan:
        test    rsi, rsi
        je      .LBB1_1
        xorps   xmm1, xmm1
        xor     eax, eax
        xorps   xmm2, xmm2
        xorps   xmm0, xmm0
.LBB1_4:
        movss   xmm3, dword ptr [rdi + 4*rax]
        subss   xmm3, xmm2
        addss   xmm0, xmm3
        movaps  xmm2, xmm0
        subss   xmm2, xmm1
        subss   xmm2, xmm3
        inc     rax
        movaps  xmm1, xmm0
        cmp     rsi, rax
        jne     .LBB1_4
        ret
.LBB1_1:
        xorps   xmm0, xmm0
        ret
