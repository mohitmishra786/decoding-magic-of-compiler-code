# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/largest.c
largest:
        movss   xmm0, DWORD PTR [rdi]
        cmp     rsi, 1
        jbe     .L1
        lea     rax, [rdi+4]
        lea     rdx, [rdi+rsi*4]
.L3:
        movss   xmm1, DWORD PTR [rax]
        add     rax, 4
        maxss   xmm1, xmm0
        movaps  xmm0, xmm1
        cmp     rax, rdx
        jne     .L3
.L1:
        ret
