# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S \
#   -masm=intel c/largest.c
largest:
        movss   xmm0, dword ptr [rdi]
        cmp     rsi, 2
        jb      .LBB0_6
        mov     eax, 1
        cmp     rsi, 9
        jb      .LBB0_5
        lea     rcx, [rsi - 1]
        mov     rdx, rcx
        and     rdx, -8
        lea     rax, [rdx + 1]
        shufps  xmm0, xmm0, 0
        xor     r8d, r8d
        movaps  xmm1, xmm0
.LBB0_3:
        movups  xmm2, xmmword ptr [rdi + 4*r8 + 4]
        maxps   xmm1, xmm2
        movups  xmm2, xmmword ptr [rdi + 4*r8 + 20]
        maxps   xmm0, xmm2
        add     r8, 8
        cmp     rdx, r8
        jne     .LBB0_3
        maxps   xmm1, xmm0
        movaps  xmm0, xmm1
        unpckhpd xmm0, xmm1
        maxps   xmm0, xmm1
        movaps  xmm1, xmm0
        shufps  xmm1, xmm0, 85
        maxss   xmm0, xmm1
        cmp     rcx, rdx
        je      .LBB0_6
.LBB0_5:
        maxss   xmm0, dword ptr [rdi + 4*rax]
        inc     rax
        cmp     rsi, rax
        jne     .LBB0_5
.LBB0_6:
        ret
