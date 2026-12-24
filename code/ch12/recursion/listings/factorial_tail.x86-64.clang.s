# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/recursion.c
factorial_tail:
        mov     eax, esi
        test    edi, edi
        je      .LBB1_7
        cmp     edi, 8
        jae     .LBB1_3
        mov     ecx, edi
        jmp     .LBB1_6
.LBB1_3:
        mov     edx, edi
        and     edx, -8
        mov     ecx, edi
        and     ecx, 7
        movd    xmm0, eax
        movaps  xmm1, xmmword ptr [rip + .LCPI1_0]
        movss   xmm1, xmm0
        movd    xmm0, edi
        pshufd  xmm2, xmm0, 0
        paddd   xmm2, xmmword ptr [rip + .LCPI1_1]
        movdqa  xmm0, xmmword ptr [rip + .LCPI1_2]
        movdqa  xmm3, xmmword ptr [rip + .LCPI1_3]
        movdqa  xmm4, xmmword ptr [rip + .LCPI1_4]
        mov     eax, edx
.LBB1_4:
        movdqa  xmm5, xmm2
        paddd   xmm5, xmm3
        pshufd  xmm6, xmm1, 245
        pmuludq xmm1, xmm2
        pshufd  xmm1, xmm1, 232
        pshufd  xmm7, xmm2, 245
        pmuludq xmm7, xmm6
        pshufd  xmm6, xmm7, 232
        punpckldq xmm1, xmm6
        pshufd  xmm6, xmm0, 245
        pmuludq xmm0, xmm5
        pshufd  xmm0, xmm0, 232
        pshufd  xmm5, xmm5, 245
        pmuludq xmm5, xmm6
        pshufd  xmm5, xmm5, 232
        punpckldq xmm0, xmm5
        paddd   xmm2, xmm4
        add     eax, -8
        jne     .LBB1_4
        pshufd  xmm2, xmm0, 245
        pmuludq xmm0, xmm1
        pshufd  xmm1, xmm1, 245
        pmuludq xmm1, xmm2
        movdqa  xmm2, xmm0
        punpckldq xmm2, xmm1
        punpckhdq xmm0, xmm1
        pmuludq xmm0, xmm2
        movd    esi, xmm0
        pshufd  xmm0, xmm1, 170
        pshufd  xmm1, xmm1, 160
        pmuludq xmm1, xmm0
        movd    eax, xmm1
        imul    eax, esi
        cmp     edi, edx
        je      .LBB1_7
.LBB1_6:
        imul    eax, ecx
        dec     ecx
        jne     .LBB1_6
.LBB1_7:
        ret
.LCPI1_0:
        .zero   4
        .long   1
        .long   1
        .long   1
.LCPI1_1:
        .long   0
        .long   4294967295
        .long   4294967294
        .long   4294967293
.LCPI1_2:
        .long   1
        .long   1
        .long   1
        .long   1
.LCPI1_3:
        .long   4294967292
        .long   4294967292
        .long   4294967292
        .long   4294967292
.LCPI1_4:
        .long   4294967288
        .long   4294967288
        .long   4294967288
        .long   4294967288
