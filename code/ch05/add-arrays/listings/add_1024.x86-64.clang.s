# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/add.c
add_1024:
        xor     eax, eax
.LBB2_1:
        movups  xmm0, xmmword ptr [rsi + 4*rax]
        movups  xmm1, xmmword ptr [rsi + 4*rax + 16]
        movups  xmm2, xmmword ptr [rdx + 4*rax]
        addps   xmm2, xmm0
        movups  xmm0, xmmword ptr [rdx + 4*rax + 16]
        addps   xmm0, xmm1
        movups  xmmword ptr [rdi + 4*rax], xmm2
        movups  xmmword ptr [rdi + 4*rax + 16], xmm0
        movups  xmm0, xmmword ptr [rsi + 4*rax + 32]
        movups  xmm1, xmmword ptr [rsi + 4*rax + 48]
        movups  xmm2, xmmword ptr [rdx + 4*rax + 32]
        addps   xmm2, xmm0
        movups  xmm0, xmmword ptr [rdx + 4*rax + 48]
        addps   xmm0, xmm1
        movups  xmmword ptr [rdi + 4*rax + 32], xmm2
        movups  xmmword ptr [rdi + 4*rax + 48], xmm0
        add     rax, 16
        cmp     rax, 1024
        jne     .LBB2_1
        ret
