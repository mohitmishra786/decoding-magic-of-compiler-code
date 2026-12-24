# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/attributes.c
sum_any:
        test    rsi, rsi
        je      .LBB2_1
        cmp     rsi, 8
        jae     .LBB2_5
        xor     ecx, ecx
        xor     eax, eax
        jmp     .LBB2_4
.LBB2_1:
        xor     eax, eax
        ret
.LBB2_5:
        mov     rcx, rsi
        and     rcx, -8
        pxor    xmm0, xmm0
        xor     eax, eax
        pxor    xmm1, xmm1
.LBB2_6:
        movdqu  xmm2, xmmword ptr [rdi + 4*rax]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + 4*rax + 16]
        paddd   xmm0, xmm2
        add     rax, 8
        cmp     rcx, rax
        jne     .LBB2_6
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        jmp     .LBB2_8
.LBB2_4:
        add     eax, dword ptr [rdi + 4*rcx]
        inc     rcx
.LBB2_8:
        cmp     rsi, rcx
        jne     .LBB2_4
        ret
