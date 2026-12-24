# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/recursion.c
factorial:
        mov     eax, 1
        test    edi, edi
        je      .LBB0_7
        cmp     edi, 8
        jae     .LBB0_3
        mov     ecx, edi
        jmp     .LBB0_6
.LBB0_3:
        mov     edx, edi
        and     edx, -8
        mov     ecx, edi
        and     ecx, 7
        movd    xmm0, edi
        pshufd  xmm0, xmm0, 0
        paddd   xmm0, xmmword ptr [rip + .LCPI0_0]
        movdqa  xmm3, xmmword ptr [rip + .LCPI0_1]
        movdqa  xmm2, xmmword ptr [rip + .LCPI0_2]
        movdqa  xmm4, xmmword ptr [rip + .LCPI0_3]
        mov     eax, edx
        movdqa  xmm1, xmm3
.LBB0_4:
        movdqa  xmm5, xmm0
        paddd   xmm5, xmm2
        movdqa  xmm6, xmm0
        pmuludq xmm6, xmm3
        pshufd  xmm3, xmm3, 245
        pshufd  xmm6, xmm6, 232
        pshufd  xmm7, xmm0, 245
        pmuludq xmm7, xmm3
        pshufd  xmm7, xmm7, 232
        movdqa  xmm3, xmm6
        punpckldq xmm3, xmm7
        pshufd  xmm6, xmm5, 245
        pmuludq xmm5, xmm1
        pshufd  xmm1, xmm1, 245
        pshufd  xmm5, xmm5, 232
        pmuludq xmm1, xmm6
        pshufd  xmm6, xmm1, 232
        movdqa  xmm1, xmm5
        punpckldq xmm1, xmm6
        paddd   xmm0, xmm4
        add     eax, -8
        jne     .LBB0_4
        pshufd  xmm0, xmm1, 245
        pmuludq xmm1, xmm3
        pshufd  xmm2, xmm3, 245
        pmuludq xmm2, xmm0
        movdqa  xmm0, xmm1
        punpckldq xmm0, xmm2
        punpckhdq xmm1, xmm2
        pmuludq xmm1, xmm0
        movd    esi, xmm1
        pshufd  xmm0, xmm2, 170
        pshufd  xmm1, xmm2, 160
        pmuludq xmm1, xmm0
        movd    eax, xmm1
        imul    eax, esi
        cmp     edi, edx
        je      .LBB0_7
.LBB0_6:
        imul    eax, ecx
        dec     ecx
        jne     .LBB0_6
.LBB0_7:
        ret
.LCPI0_0:
        .long   0
        .long   4294967295
        .long   4294967294
        .long   4294967293
.LCPI0_1:
        .long   1
        .long   1
        .long   1
        .long   1
.LCPI0_2:
        .long   4294967292
        .long   4294967292
        .long   4294967292
        .long   4294967292
.LCPI0_3:
        .long   4294967288
        .long   4294967288
        .long   4294967288
        .long   4294967288
