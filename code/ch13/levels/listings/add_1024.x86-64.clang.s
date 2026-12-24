# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/levels.c
add_1024:
        xor     eax, eax
.LBB1_1:
        movdqu  xmm0, xmmword ptr [rsi + 4*rax]
        movdqu  xmm1, xmmword ptr [rsi + 4*rax + 16]
        movdqu  xmm2, xmmword ptr [rdi + 4*rax]
        paddd   xmm2, xmm0
        movdqu  xmm0, xmmword ptr [rdi + 4*rax + 16]
        paddd   xmm0, xmm1
        movdqu  xmm1, xmmword ptr [rdi + 4*rax + 32]
        movdqu  xmm3, xmmword ptr [rdi + 4*rax + 48]
        movdqu  xmmword ptr [rdi + 4*rax], xmm2
        movdqu  xmmword ptr [rdi + 4*rax + 16], xmm0
        movdqu  xmm0, xmmword ptr [rsi + 4*rax + 32]
        paddd   xmm0, xmm1
        movdqu  xmm1, xmmword ptr [rsi + 4*rax + 48]
        paddd   xmm1, xmm3
        movdqu  xmmword ptr [rdi + 4*rax + 32], xmm0
        movdqu  xmmword ptr [rdi + 4*rax + 48], xmm1
        add     rax, 16
        cmp     rax, 1024
        jne     .LBB1_1
        ret
