# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/index.c
sum_size:
        test    rdx, rdx
        je      .LBB2_1
        cmp     rdx, 8
        jae     .LBB2_4
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB2_7
.LBB2_1:
        xor     eax, eax
        ret
.LBB2_4:
        mov     rcx, rdx
        and     rcx, -8
        lea     rax, [rdi + 4*rsi]
        add     rax, 16
        pxor    xmm0, xmm0
        xor     r8d, r8d
        pxor    xmm1, xmm1
.LBB2_5:
        movdqu  xmm2, xmmword ptr [rax + 4*r8 - 16]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rax + 4*r8]
        paddd   xmm0, xmm2
        add     r8, 8
        cmp     rcx, r8
        jne     .LBB2_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     rdx, rcx
        je      .LBB2_9
.LBB2_7:
        lea     rsi, [rdi + 4*rsi]
.LBB2_8:
        add     eax, dword ptr [rsi + 4*rcx]
        inc     rcx
        cmp     rdx, rcx
        jne     .LBB2_8
.LBB2_9:
        ret
