# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/walk.c
sum_rows:
        add     rdi, 112
        xor     eax, eax
        xor     ecx, ecx
.LBB0_1:
        movd    xmm1, eax
        pxor    xmm0, xmm0
        xor     eax, eax
.LBB0_2:
        movdqu  xmm2, xmmword ptr [rdi + 4*rax - 112]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*rax - 96]
        paddd   xmm0, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*rax - 80]
        movdqu  xmm3, xmmword ptr [rdi + 4*rax - 64]
        movdqu  xmm4, xmmword ptr [rdi + 4*rax - 48]
        paddd   xmm4, xmm2
        paddd   xmm4, xmm1
        movdqu  xmm2, xmmword ptr [rdi + 4*rax - 32]
        paddd   xmm2, xmm3
        paddd   xmm2, xmm0
        movdqu  xmm1, xmmword ptr [rdi + 4*rax - 16]
        paddd   xmm1, xmm4
        movdqu  xmm0, xmmword ptr [rdi + 4*rax]
        paddd   xmm0, xmm2
        add     rax, 32
        cmp     rax, 1024
        jne     .LBB0_2
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        inc     rcx
        add     rdi, 4096
        cmp     rcx, 1024
        jne     .LBB0_1
        ret
