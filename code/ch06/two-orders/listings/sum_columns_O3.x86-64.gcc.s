# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/walk.c
sum_columns:
        lea     rcx, [rdi+4096]
        mov     rax, rdi
        xor     esi, esi
        mov     rdx, rcx
        lea     rdi, [rdi+4198400]
.L8:
        pxor    xmm0, xmm0
.L9:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 16
        paddd   xmm0, xmm2
        cmp     rax, rdx
        jne     .L9
        movdqa  xmm1, xmm0
        add     rdx, 4096
        psrldq  xmm1, 8
        paddd   xmm0, xmm1
        movdqa  xmm1, xmm0
        psrldq  xmm1, 4
        paddd   xmm0, xmm1
        movd    eax, xmm0
        add     esi, eax
        mov     rax, rcx
        cmp     rdx, rdi
        je      .L7
        add     rcx, 4096
        jmp     .L8
.L7:
        mov     eax, esi
        ret
