# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
sum_of_seven:
        test    esi, esi
        jle     .LBB2_19
        push    rbp
        push    r15
        push    r14
        push    r12
        push    rbx
        mov     rax, qword ptr [rdi]
        mov     rcx, qword ptr [rdi + 8]
        mov     rdx, qword ptr [rdi + 16]
        mov     r8, qword ptr [rdi + 24]
        mov     r9, qword ptr [rdi + 32]
        mov     r10, qword ptr [rdi + 40]
        mov     r11, qword ptr [rdi + 48]
        mov     rdi, qword ptr [rdi + 56]
        mov     ebx, esi
        cmp     esi, 4
        jb      .LBB2_2
        mov     r14, rcx
        sub     r14, rax
        cmp     r14, -63
        setae   bpl
        mov     r14, rdx
        sub     r14, rax
        cmp     r14, -63
        setae   r14b
        or      r14b, bpl
        mov     r15, r8
        sub     r15, rax
        cmp     r15, -63
        setae   bpl
        mov     r15, r9
        sub     r15, rax
        cmp     r15, -63
        setae   r15b
        or      r15b, bpl
        or      r15b, r14b
        mov     r14, r10
        sub     r14, rax
        cmp     r14, -63
        setae   bpl
        mov     r14, r11
        sub     r14, rax
        cmp     r14, -63
        setae   r14b
        or      r14b, bpl
        mov     r12, rdi
        sub     r12, rax
        cmp     r12, -63
        setae   bpl
        or      bpl, r14b
        or      bpl, r15b
        test    bpl, 1
        je      .LBB2_5
.LBB2_2:
        xor     esi, esi
.LBB2_14:
        mov     r14, rsi
        test    bl, 1
        je      .LBB2_16
        vmovss  xmm0, dword ptr [rcx + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [r8 + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [r9 + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [r10 + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [r11 + 4*rsi]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rsi]
        vmovss  dword ptr [rax + 4*rsi], xmm0
        lea     r14, [rsi + 1]
.LBB2_16:
        lea     r15, [rbx - 1]
        cmp     rsi, r15
        je      .LBB2_18
.LBB2_17:
        vmovss  xmm0, dword ptr [rcx + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [r8 + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [r9 + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [r10 + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [r11 + 4*r14]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r14]
        vmovss  dword ptr [rax + 4*r14], xmm0
        vmovss  xmm0, dword ptr [rcx + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [r8 + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [r9 + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [r10 + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [r11 + 4*r14 + 4]
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*r14 + 4]
        vmovss  dword ptr [rax + 4*r14 + 4], xmm0
        add     r14, 2
        cmp     rbx, r14
        jne     .LBB2_17
.LBB2_18:
        pop     rbx
        pop     r12
        pop     r14
        pop     r15
        pop     rbp
.LBB2_19:
        vzeroupper
        ret
.LBB2_5:
        cmp     esi, 16
        jae     .LBB2_7
        xor     esi, esi
        jmp     .LBB2_11
.LBB2_7:
        mov     esi, ebx
        and     esi, 2147483632
        mov     r14d, ebx
        shr     r14d, 4
        and     r14d, 134217727
        shl     r14, 6
        xor     r15d, r15d
.LBB2_8:
        vmovups ymm0, ymmword ptr [rcx + r15]
        vmovups ymm1, ymmword ptr [rcx + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + r15]
        vaddps  ymm1, ymm1, ymmword ptr [rdx + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [r8 + r15]
        vaddps  ymm1, ymm1, ymmword ptr [r8 + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [r9 + r15]
        vaddps  ymm1, ymm1, ymmword ptr [r9 + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [r10 + r15]
        vaddps  ymm1, ymm1, ymmword ptr [r10 + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [r11 + r15]
        vaddps  ymm1, ymm1, ymmword ptr [r11 + r15 + 32]
        vaddps  ymm0, ymm0, ymmword ptr [rdi + r15]
        vaddps  ymm1, ymm1, ymmword ptr [rdi + r15 + 32]
        vmovups ymmword ptr [rax + r15], ymm0
        vmovups ymmword ptr [rax + r15 + 32], ymm1
        add     r15, 64
        cmp     r14, r15
        jne     .LBB2_8
        cmp     esi, ebx
        je      .LBB2_18
        test    bl, 12
        je      .LBB2_14
.LBB2_11:
        mov     r14, rsi
        mov     esi, ebx
        and     esi, 2147483644
.LBB2_12:
        vmovups xmm0, xmmword ptr [rcx + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [rdx + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [r8 + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [r9 + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [r10 + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [r11 + 4*r14]
        vaddps  xmm0, xmm0, xmmword ptr [rdi + 4*r14]
        vmovups xmmword ptr [rax + 4*r14], xmm0
        add     r14, 4
        cmp     rsi, r14
        jne     .LBB2_12
        cmp     esi, ebx
        je      .LBB2_18
        jmp     .LBB2_14
