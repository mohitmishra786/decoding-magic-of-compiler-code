# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/length.c
count_spaces:
        push    rbx
        mov     rbx, rdi
        call    strlen@PLT
        test    rax, rax
        je      .LBB0_1
        cmp     rax, 8
        jae     .LBB0_5
        xor     edx, edx
        xor     ecx, ecx
        jmp     .LBB0_4
.LBB0_1:
        xor     ecx, ecx
        jmp     .LBB0_9
.LBB0_5:
        mov     rdx, rax
        and     rdx, -8
        pxor    xmm0, xmm0
        xor     ecx, ecx
        movdqa  xmm1, xmmword ptr [rip + .LCPI0_0]
        movdqa  xmm3, xmmword ptr [rip + .LCPI0_1]
        pxor    xmm2, xmm2
.LBB0_6:
        movd    xmm4, dword ptr [rbx + rcx]
        movd    xmm5, dword ptr [rbx + rcx + 4]
        pcmpeqb xmm4, xmm1
        punpcklbw xmm4, xmm4
        punpcklwd xmm4, xmm4
        pand    xmm4, xmm3
        paddd   xmm2, xmm4
        pcmpeqb xmm5, xmm1
        punpcklbw xmm5, xmm5
        punpcklwd xmm5, xmm5
        pand    xmm5, xmm3
        paddd   xmm0, xmm5
        add     rcx, 8
        cmp     rdx, rcx
        jne     .LBB0_6
        paddd   xmm0, xmm2
        pshufd  xmm1, xmm0, 238
        paddd   xmm1, xmm0
        pshufd  xmm0, xmm1, 85
        paddd   xmm0, xmm1
        movd    ecx, xmm0
        jmp     .LBB0_8
.LBB0_4:
        xor     esi, esi
        cmp     byte ptr [rbx + rdx], 32
        sete    sil
        add     ecx, esi
        inc     rdx
.LBB0_8:
        cmp     rax, rdx
        jne     .LBB0_4
.LBB0_9:
        mov     eax, ecx
        pop     rbx
        ret
.LCPI0_0:
        .byte   32
        .byte   32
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
.LCPI0_1:
        .long   1
        .long   1
        .long   1
        .long   1
