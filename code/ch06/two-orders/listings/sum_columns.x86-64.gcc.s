# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/walk.c
sum_columns:
        mov     rcx, rdi
        lea     rdx, [rdi+4194304]
        lea     rsi, [rdi+4096]
        pxor    xmm0, xmm0
.L8:
        mov     rax, rcx
.L9:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 4096
        paddd   xmm0, xmm2
        cmp     rdx, rax
        jne     .L9
        add     rcx, 16
        add     rdx, 16
        cmp     rsi, rcx
        jne     .L8
        movdqa  xmm1, xmm0
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        ret
