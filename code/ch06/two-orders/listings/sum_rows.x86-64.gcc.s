# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/walk.c
sum_rows:
        lea     rcx, [rdi+4096]
        mov     rax, rdi
        xor     esi, esi
        mov     rdx, rcx
        lea     rdi, [rdi+4198400]
.L2:
        pxor    xmm0, xmm0
.L3:
        movdqu  xmm2, XMMWORD PTR [rax]
        add     rax, 16
        paddd   xmm0, xmm2
        cmp     rax, rdx
        jne     .L3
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
        je      .L1
        add     rcx, 4096
        jmp     .L2
.L1:
        mov     eax, esi
        ret
