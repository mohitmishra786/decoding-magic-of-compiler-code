# Clang 23.1.8, x86-64
# clang++ -std=c++20 -O2 -S -masm=intel cpp/closed.cc
total_rects:
        test    esi, esi
        jle     .LBB1_1
        mov     ecx, esi
        cmp     esi, 8
        jae     .LBB1_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB1_7
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_4:
        mov     edx, ecx
        and     edx, 2147483640
        mov     eax, ecx
        shr     eax, 3
        and     eax, 268435455
        shl     rax, 6
        pxor    xmm0, xmm0
        xor     esi, esi
        pxor    xmm1, xmm1
.LBB1_5:
        movups  xmm2, xmmword ptr [rdi + rsi]
        movups  xmm3, xmmword ptr [rdi + rsi + 16]
        movups  xmm4, xmmword ptr [rdi + rsi + 32]
        movups  xmm5, xmmword ptr [rdi + rsi + 48]
        movaps  xmm6, xmm2
        shufps  xmm6, xmm3, 136
        movaps  xmm7, xmm2
        shufps  xmm7, xmm3, 221
        pmuludq xmm7, xmm6
        movaps  xmm6, xmm4
        shufps  xmm6, xmm5, 136
        movaps  xmm8, xmm4
        shufps  xmm8, xmm5, 221
        pmuludq xmm8, xmm6
        movaps  xmm6, xmm2
        shufps  xmm6, xmm3, 170
        shufps  xmm2, xmm3, 255
        pmuludq xmm2, xmm6
        pshufd  xmm2, xmm2, 232
        pshufd  xmm3, xmm7, 232
        punpckldq xmm3, xmm2
        paddd   xmm1, xmm3
        movaps  xmm2, xmm4
        shufps  xmm2, xmm5, 170
        shufps  xmm4, xmm5, 255
        pmuludq xmm4, xmm2
        pshufd  xmm2, xmm4, 232
        pshufd  xmm3, xmm8, 232
        punpckldq xmm3, xmm2
        paddd   xmm0, xmm3
        add     rsi, 64
        cmp     rax, rsi
        jne     .LBB1_5
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    eax, xmm0
        cmp     edx, ecx
        je      .LBB1_8
.LBB1_7:
        mov     esi, dword ptr [rdi + 8*rdx + 4]
        imul    esi, dword ptr [rdi + 8*rdx]
        add     eax, esi
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB1_7
.LBB1_8:
        ret
