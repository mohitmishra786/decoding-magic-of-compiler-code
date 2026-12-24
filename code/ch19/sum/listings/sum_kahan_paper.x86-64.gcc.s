# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fassociative-math -fno-signed-zeros \
#   -fno-trapping-math -fno-unroll-loops -S -masm=intel c/sum.c
sum_kahan:
        test    rsi, rsi
        je      .L10
        pxor    xmm2, xmm2
        lea     rax, [rdi+rsi*4]
        movaps  xmm0, xmm2
.L9:
        movss   xmm1, DWORD PTR [rdi]
        add     rdi, 4
        addss   xmm0, xmm1
        subss   xmm0, xmm2
        movaps  xmm2, xmm1
        subss   xmm2, xmm1
        cmp     rdi, rax
        jne     .L9
        ret
.L10:
        pxor    xmm0, xmm0
        ret
