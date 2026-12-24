# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/counter.c
sum_into_float:
        test    edx, edx
        jle     .LBB1_9
        movss   xmm0, dword ptr [rdi]
        mov     r8d, edx
        mov     eax, r8d
        and     eax, 3
        cmp     edx, 4
        jae     .LBB1_10
        xor     ecx, ecx
        jmp     .LBB1_4
.LBB1_10:
        and     r8d, 2147483644
        xor     ecx, ecx
        movss   xmm1, dword ptr [rip + .LCPI1_0]
        jmp     .LBB1_11
.LBB1_19:
        addss   xmm0, xmm2
        addss   xmm0, xmm3
        addss   xmm0, xmm4
        addss   xmm0, xmm5
        add     rcx, 4
        cmp     r8, rcx
        je      .LBB1_3
.LBB1_11:
        cmp     dword ptr [rsi + 4*rcx], 0
        movaps  xmm2, xmm1
        jg      .LBB1_13
        xorps   xmm2, xmm2
.LBB1_13:
        cmp     dword ptr [rsi + 4*rcx + 4], 0
        movaps  xmm3, xmm1
        jg      .LBB1_15
        xorps   xmm3, xmm3
.LBB1_15:
        cmp     dword ptr [rsi + 4*rcx + 8], 0
        movaps  xmm4, xmm1
        jg      .LBB1_17
        xorps   xmm4, xmm4
.LBB1_17:
        cmp     dword ptr [rsi + 4*rcx + 12], 0
        movaps  xmm5, xmm1
        jg      .LBB1_19
        xorps   xmm5, xmm5
        jmp     .LBB1_19
.LBB1_3:
        test    rax, rax
        je      .LBB1_8
.LBB1_4:
        lea     rcx, [rsi + 4*rcx]
        xor     edx, edx
        movss   xmm1, dword ptr [rip + .LCPI1_0]
        jmp     .LBB1_5
.LBB1_7:
        addss   xmm0, xmm2
        inc     rdx
        cmp     rax, rdx
        je      .LBB1_8
.LBB1_5:
        cmp     dword ptr [rcx + 4*rdx], 0
        movaps  xmm2, xmm1
        jg      .LBB1_7
        xorps   xmm2, xmm2
        jmp     .LBB1_7
.LBB1_8:
        movss   dword ptr [rdi], xmm0
.LBB1_9:
        ret
.LCPI1_0:
        .long   0x3f800000
