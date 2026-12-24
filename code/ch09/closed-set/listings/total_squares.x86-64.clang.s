# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
total_squares:
        test    esi, esi
        jle     .LBB2_1
        mov     ecx, esi
        cmp     esi, 8
        jae     .LBB2_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB2_7
.LBB2_1:
        xor     eax, eax
        ret
.LBB2_4:
        mov     edx, ecx
        and     edx, 2147483640
        mov     eax, ecx
        shr     eax, 3
        and     eax, 268435455
        shl     rax, 5
        pxor    xmm0, xmm0
        xor     esi, esi
        pxor    xmm1, xmm1
.LBB2_5:
        movdqu  xmm2, xmmword ptr [rdi + rsi]
        movdqu  xmm3, xmmword ptr [rdi + rsi + 16]
        pshufd  xmm4, xmm2, 245
        pmuludq xmm2, xmm2
        pshufd  xmm2, xmm2, 232
        pmuludq xmm4, xmm4
        pshufd  xmm4, xmm4, 232
        punpckldq xmm2, xmm4
        paddd   xmm1, xmm2
        pshufd  xmm2, xmm3, 245
        pmuludq xmm3, xmm3
        pshufd  xmm3, xmm3, 232
        pmuludq xmm2, xmm2
        pshufd  xmm2, xmm2, 232
        punpckldq xmm3, xmm2
        paddd   xmm0, xmm3
        add     rsi, 32
        cmp     rax, rsi
        jne     .LBB2_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     edx, ecx
        je      .LBB2_8
.LBB2_7:
        mov     esi, dword ptr [rdi + 4*rdx]
        imul    esi, esi
        add     eax, esi
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB2_7
.LBB2_8:
        ret
