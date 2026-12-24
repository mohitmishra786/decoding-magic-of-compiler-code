# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fassociative-math -fno-signed-zeros \
#   -fno-trapping-math -fno-unroll-loops -S -masm=intel c/sum.c
sum_kahan:
        test    rsi, rsi
        je      .LBB1_1
        cmp     rsi, 4
        jae     .LBB1_5
        xorps   xmm0, xmm0
        xor     eax, eax
        jmp     .LBB1_4
.LBB1_1:
        xorps   xmm0, xmm0
        ret
.LBB1_5:
        mov     rax, rsi
        and     rax, -4
        xorps   xmm0, xmm0
        xor     ecx, ecx
.LBB1_6:
        movups  xmm1, xmmword ptr [rdi + 4*rcx]
        addps   xmm0, xmm1
        add     rcx, 4
        cmp     rax, rcx
        jne     .LBB1_6
        movaps  xmm1, xmm0
        unpckhpd xmm1, xmm0
        addps   xmm1, xmm0
        movaps  xmm0, xmm1
        shufps  xmm0, xmm1, 85
        addss   xmm0, xmm1
        jmp     .LBB1_8
.LBB1_4:
        addss   xmm0, dword ptr [rdi + 4*rax]
        inc     rax
.LBB1_8:
        cmp     rsi, rax
        jne     .LBB1_4
        ret
