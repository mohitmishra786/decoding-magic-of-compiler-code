# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/length.c
replace_once:
        push    rbx
        mov     rbx, rdi
        call    strlen@PLT
        test    rax, rax
        je      .LBB2_95
        cmp     rax, 8
        jae     .LBB2_3
        xor     ecx, ecx
        jmp     .LBB2_92
.LBB2_3:
        cmp     rax, 32
        jae     .LBB2_5
        xor     ecx, ecx
        jmp     .LBB2_73
.LBB2_5:
        mov     rcx, rax
        and     rcx, -32
        xor     edx, edx
        movdqa  xmm0, xmmword ptr [rip + .LCPI2_0]
        jmp     .LBB2_6
.LBB2_70:
        add     rdx, 32
        cmp     rcx, rdx
        je      .LBB2_71
.LBB2_6:
        movdqu  xmm2, xmmword ptr [rbx + rdx]
        pcmpeqb xmm2, xmm0
        movd    esi, xmm2
        test    sil, 1
        je      .LBB2_8
        mov     byte ptr [rbx + rdx], 95
.LBB2_8:
        mov     edi, esi
        shr     edi, 8
        test    dil, 1
        je      .LBB2_10
        mov     byte ptr [rbx + rdx + 1], 95
.LBB2_10:
        mov     edi, esi
        shr     edi, 16
        test    dil, 1
        je      .LBB2_12
        mov     byte ptr [rbx + rdx + 2], 95
.LBB2_12:
        shr     esi, 24
        test    sil, 1
        je      .LBB2_14
        mov     byte ptr [rbx + rdx + 3], 95
.LBB2_14:
        pextrw  esi, xmm2, 2
        test    sil, 1
        je      .LBB2_16
        mov     byte ptr [rbx + rdx + 4], 95
.LBB2_16:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_18
        mov     byte ptr [rbx + rdx + 5], 95
.LBB2_18:
        pextrw  esi, xmm2, 3
        test    sil, 1
        je      .LBB2_20
        mov     byte ptr [rbx + rdx + 6], 95
.LBB2_20:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_22
        mov     byte ptr [rbx + rdx + 7], 95
.LBB2_22:
        pextrw  esi, xmm2, 4
        test    sil, 1
        je      .LBB2_24
        mov     byte ptr [rbx + rdx + 8], 95
.LBB2_24:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_26
        mov     byte ptr [rbx + rdx + 9], 95
.LBB2_26:
        movdqu  xmm1, xmmword ptr [rbx + rdx + 16]
        pextrw  esi, xmm2, 5
        test    sil, 1
        je      .LBB2_28
        mov     byte ptr [rbx + rdx + 10], 95
.LBB2_28:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_30
        mov     byte ptr [rbx + rdx + 11], 95
.LBB2_30:
        pextrw  esi, xmm2, 6
        test    sil, 1
        je      .LBB2_32
        mov     byte ptr [rbx + rdx + 12], 95
.LBB2_32:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_34
        mov     byte ptr [rbx + rdx + 13], 95
.LBB2_34:
        pextrw  esi, xmm2, 7
        test    sil, 1
        je      .LBB2_36
        mov     byte ptr [rbx + rdx + 14], 95
.LBB2_36:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_38
        mov     byte ptr [rbx + rdx + 15], 95
.LBB2_38:
        pcmpeqb xmm1, xmm0
        movd    esi, xmm1
        test    sil, 1
        je      .LBB2_40
        mov     byte ptr [rbx + rdx + 16], 95
.LBB2_40:
        mov     edi, esi
        shr     edi, 8
        test    dil, 1
        je      .LBB2_42
        mov     byte ptr [rbx + rdx + 17], 95
.LBB2_42:
        mov     edi, esi
        shr     edi, 16
        test    dil, 1
        je      .LBB2_44
        mov     byte ptr [rbx + rdx + 18], 95
.LBB2_44:
        shr     esi, 24
        test    sil, 1
        je      .LBB2_46
        mov     byte ptr [rbx + rdx + 19], 95
.LBB2_46:
        pextrw  esi, xmm1, 2
        test    sil, 1
        je      .LBB2_48
        mov     byte ptr [rbx + rdx + 20], 95
.LBB2_48:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_50
        mov     byte ptr [rbx + rdx + 21], 95
.LBB2_50:
        pextrw  esi, xmm1, 3
        test    sil, 1
        je      .LBB2_52
        mov     byte ptr [rbx + rdx + 22], 95
.LBB2_52:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_54
        mov     byte ptr [rbx + rdx + 23], 95
.LBB2_54:
        pextrw  esi, xmm1, 4
        test    sil, 1
        je      .LBB2_56
        mov     byte ptr [rbx + rdx + 24], 95
.LBB2_56:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_58
        mov     byte ptr [rbx + rdx + 25], 95
.LBB2_58:
        pextrw  esi, xmm1, 5
        test    sil, 1
        je      .LBB2_60
        mov     byte ptr [rbx + rdx + 26], 95
.LBB2_60:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_62
        mov     byte ptr [rbx + rdx + 27], 95
.LBB2_62:
        pextrw  esi, xmm1, 6
        test    sil, 1
        je      .LBB2_64
        mov     byte ptr [rbx + rdx + 28], 95
.LBB2_64:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_66
        mov     byte ptr [rbx + rdx + 29], 95
.LBB2_66:
        pextrw  esi, xmm1, 7
        test    sil, 1
        je      .LBB2_68
        mov     byte ptr [rbx + rdx + 30], 95
.LBB2_68:
        shr     esi, 8
        test    sil, 1
        je      .LBB2_70
        mov     byte ptr [rbx + rdx + 31], 95
        jmp     .LBB2_70
.LBB2_71:
        cmp     rax, rcx
        je      .LBB2_95
        test    al, 24
        je      .LBB2_92
.LBB2_73:
        mov     rdx, rcx
        mov     rcx, rax
        and     rcx, -8
        movdqa  xmm0, xmmword ptr [rip + .LCPI2_1]
        movdqa  xmm1, xmmword ptr [rip + .LCPI2_2]
        movdqa  xmm2, xmmword ptr [rip + .LCPI2_3]
        movdqa  xmm3, xmmword ptr [rip + .LCPI2_4]
        movdqa  xmm4, xmmword ptr [rip + .LCPI2_5]
        movdqa  xmm5, xmmword ptr [rip + .LCPI2_6]
        movdqa  xmm6, xmmword ptr [rip + .LCPI2_7]
        movdqa  xmm7, xmmword ptr [rip + .LCPI2_8]
        jmp     .LBB2_74
.LBB2_90:
        add     rdx, 8
        cmp     rcx, rdx
        je      .LBB2_91
.LBB2_74:
        movq    xmm8, qword ptr [rbx + rdx]
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm0
        movd    esi, xmm9
        test    sil, 1
        je      .LBB2_76
        mov     byte ptr [rbx + rdx], 95
.LBB2_76:
        punpcklbw xmm8, xmm8
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm1
        movd    esi, xmm9
        shr     esi, 16
        test    sil, 1
        je      .LBB2_78
        mov     byte ptr [rbx + rdx + 1], 95
.LBB2_78:
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm2
        pextrw  esi, xmm9, 2
        test    sil, 1
        je      .LBB2_80
        mov     byte ptr [rbx + rdx + 2], 95
.LBB2_80:
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm3
        pextrw  esi, xmm9, 3
        test    sil, 1
        je      .LBB2_82
        mov     byte ptr [rbx + rdx + 3], 95
.LBB2_82:
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm4
        pextrw  esi, xmm9, 4
        test    sil, 1
        je      .LBB2_84
        mov     byte ptr [rbx + rdx + 4], 95
.LBB2_84:
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm5
        pextrw  esi, xmm9, 5
        test    sil, 1
        je      .LBB2_86
        mov     byte ptr [rbx + rdx + 5], 95
.LBB2_86:
        movdqa  xmm9, xmm8
        pcmpeqb xmm9, xmm6
        pextrw  esi, xmm9, 6
        test    sil, 1
        je      .LBB2_88
        mov     byte ptr [rbx + rdx + 6], 95
.LBB2_88:
        pcmpeqb xmm8, xmm7
        pextrw  esi, xmm8, 7
        test    sil, 1
        je      .LBB2_90
        mov     byte ptr [rbx + rdx + 7], 95
        jmp     .LBB2_90
.LBB2_91:
        cmp     rax, rcx
        je      .LBB2_95
.LBB2_92:
        cmp     byte ptr [rbx + rcx], 32
        jne     .LBB2_94
        mov     byte ptr [rbx + rcx], 95
.LBB2_94:
        inc     rcx
        jmp     .LBB2_91
.LBB2_95:
        pop     rbx
        ret
.LCPI2_0:
        .zero   16,32
.LCPI2_1:
        .long   32
        .long   32
        .long   32
        .long   32
.LCPI2_2:
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
.LCPI2_3:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
.LCPI2_4:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
.LCPI2_5:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
.LCPI2_6:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
        .zero   1
        .zero   1
.LCPI2_7:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
        .zero   1
        .zero   1
.LCPI2_8:
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .zero   1
        .byte   32
        .byte   32
