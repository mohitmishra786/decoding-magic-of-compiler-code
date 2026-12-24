# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/helper.c
weigh:
        test    esi, esi
        jle     .LBB2_1
        push    rbp
        push    rbx
        push    rax
        mov     ebp, esi
        mov     rbx, rdi
        mov     edi, edx
        call    weight@PLT
        mov     edx, ebp
        cmp     ebp, 8
        jae     .LBB2_5
        xor     esi, esi
        xor     ecx, ecx
        jmp     .LBB2_8
.LBB2_1:
        xor     eax, eax
        ret
.LBB2_5:
        mov     esi, edx
        and     esi, 2147483640
        movd    xmm0, eax
        pshufd  xmm0, xmm0, 0
        mov     ecx, edx
        shr     ecx, 3
        and     ecx, 268435455
        shl     rcx, 5
        pxor    xmm1, xmm1
        xor     edi, edi
        pshufd  xmm3, xmm0, 245
        pxor    xmm2, xmm2
.LBB2_6:
        movdqu  xmm4, xmmword ptr [rbx + rdi]
        movdqu  xmm5, xmmword ptr [rbx + rdi + 16]
        movdqa  xmm6, xmm0
        pmuludq xmm6, xmm4
        pshufd  xmm6, xmm6, 232
        pshufd  xmm4, xmm4, 245
        pmuludq xmm4, xmm3
        pshufd  xmm4, xmm4, 232
        punpckldq xmm6, xmm4
        paddd   xmm2, xmm6
        movdqa  xmm4, xmm0
        pmuludq xmm4, xmm5
        pshufd  xmm4, xmm4, 232
        pshufd  xmm5, xmm5, 245
        pmuludq xmm5, xmm3
        pshufd  xmm5, xmm5, 232
        punpckldq xmm4, xmm5
        paddd   xmm1, xmm4
        add     rdi, 32
        cmp     rcx, rdi
        jne     .LBB2_6
        paddd   xmm1, xmm2
        pshufd  xmm0, xmm1, 238
        paddd   xmm0, xmm1
        pshufd  xmm1, xmm0, 85
        paddd   xmm1, xmm0
        movd    ecx, xmm1
        cmp     esi, edx
        je      .LBB2_9
.LBB2_8:
        mov     edi, dword ptr [rbx + 4*rsi]
        imul    edi, eax
        add     ecx, edi
        inc     rsi
        cmp     rdx, rsi
        jne     .LBB2_8
.LBB2_9:
        add     rsp, 8
        pop     rbx
        pop     rbp
        mov     eax, ecx
        ret
