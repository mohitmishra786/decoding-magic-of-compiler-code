# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/attributes.c
sum_of_eights:
        lea     rax, [rdi+rsi*4]
        pxor    xmm0, xmm0
.L15:
        movdqu  xmm2, XMMWORD PTR [rdi]
        add     rdi, 16
        paddd   xmm0, xmm2
        cmp     rax, rdi
        jne     .L15
        movdqa  xmm1, xmm0
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        ret
