# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/work.c
sum_kept:
        test    esi, esi
        jle     .LBB2_1
        mov     eax, esi
        cmp     esi, 8
        jae     .LBB2_4
        xor     ecx, ecx
        xor     edx, edx
        jmp     .LBB2_7
.LBB2_1:
        xor     edx, edx
        ret
.LBB2_4:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        pxor    xmm0, xmm0
        xor     esi, esi
        pxor    xmm1, xmm1
.LBB2_5:
        movdqu  xmm2, xmmword ptr [rdi + rsi]
        paddd   xmm1, xmm2
        movdqu  xmm2, xmmword ptr [rdi + rsi + 16]
        paddd   xmm0, xmm2
        add     rsi, 32
        cmp     rdx, rsi
        jne     .LBB2_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    edx, xmm0
        cmp     ecx, eax
        je      .LBB2_8
.LBB2_7:
        add     edx, dword ptr [rdi + 4*rcx]
        inc     rcx
        cmp     rax, rcx
        jne     .LBB2_7
.LBB2_8:
        ret
