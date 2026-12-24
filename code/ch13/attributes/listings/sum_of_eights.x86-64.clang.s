# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/attributes.c
sum_of_eights:
        pxor    xmm0, xmm0
        xor     eax, eax
        pxor    xmm1, xmm1
.LBB3_1:
        movdqu  xmm2, xmmword ptr [rdi + 4*rax]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*rax + 16]
        paddd   xmm0, xmm2
        add     rax, 8
        cmp     rsi, rax
        jne     .LBB3_1
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        ret
