# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-unroll-loops -S -masm=intel c/sum.c
sum_kahan:
        test    rsi, rsi
        je      .L10
        pxor    xmm2, xmm2
        lea     rax, [rdi+rsi*4]
        movaps  xmm1, xmm2
.L9:
        movss   xmm0, DWORD PTR [rdi]
        movaps  xmm3, xmm1
        add     rdi, 4
        subss   xmm0, xmm2
        addss   xmm1, xmm0
        movaps  xmm2, xmm1
        subss   xmm2, xmm3
        subss   xmm2, xmm0
        cmp     rax, rdi
        jne     .L9
        movaps  xmm0, xmm1
        ret
.L10:
        pxor    xmm1, xmm1
        movaps  xmm0, xmm1
        ret
