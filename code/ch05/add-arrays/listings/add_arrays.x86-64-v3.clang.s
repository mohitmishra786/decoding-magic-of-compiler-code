# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/add.c
add_arrays:
        test    ecx, ecx
        jle     .LBB0_19
        mov     eax, ecx
        cmp     ecx, 4
        jb      .LBB0_2
        mov     r8, rsi
        sub     r8, rdi
        cmp     r8, -127
        setae   r8b
        mov     r9, rdx
        sub     r9, rdi
        cmp     r9, -127
        setae   r9b
        or      r9b, r8b
        je      .LBB0_5
.LBB0_2:
        xor     ecx, ecx
.LBB0_14:
        mov     r9d, eax
        sub     r9d, ecx
        mov     r8, rcx
        and     r9d, 7
        je      .LBB0_17
        mov     r8, rcx
.LBB0_16:
        vmovss  xmm0, dword ptr [rsi + 4*r8]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8]
        vmovss  dword ptr [rdi + 4*r8], xmm0
        inc     r8
        dec     r9
        jne     .LBB0_16
.LBB0_17:
        sub     rcx, rax
        cmp     rcx, -8
        ja      .LBB0_19
.LBB0_18:
        vmovss  xmm0, dword ptr [rsi + 4*r8]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8]
        vmovss  dword ptr [rdi + 4*r8], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 4]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 4]
        vmovss  dword ptr [rdi + 4*r8 + 4], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 8]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 8]
        vmovss  dword ptr [rdi + 4*r8 + 8], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 12]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 12]
        vmovss  dword ptr [rdi + 4*r8 + 12], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 16]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 16]
        vmovss  dword ptr [rdi + 4*r8 + 16], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 20]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 20]
        vmovss  dword ptr [rdi + 4*r8 + 20], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 24]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 24]
        vmovss  dword ptr [rdi + 4*r8 + 24], xmm0
        vmovss  xmm0, dword ptr [rsi + 4*r8 + 28]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*r8 + 28]
        vmovss  dword ptr [rdi + 4*r8 + 28], xmm0
        add     r8, 8
        cmp     rax, r8
        jne     .LBB0_18
.LBB0_19:
        vzeroupper
        ret
.LBB0_5:
        cmp     ecx, 32
        jae     .LBB0_7
        xor     ecx, ecx
        jmp     .LBB0_11
.LBB0_7:
        mov     ecx, eax
        and     ecx, 2147483616
        mov     r8d, eax
        shr     r8d, 5
        and     r8d, 67108863
        shl     r8, 7
        xor     r9d, r9d
.LBB0_8:
        vmovups ymm0, ymmword ptr [rsi + r9]
        vmovups ymm1, ymmword ptr [rsi + r9 + 32]
        vmovups ymm2, ymmword ptr [rsi + r9 + 64]
        vmovups ymm3, ymmword ptr [rsi + r9 + 96]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + r9]
        vaddps  ymm1, ymm1, ymmword ptr [rdx + r9 + 32]
        vaddps  ymm2, ymm2, ymmword ptr [rdx + r9 + 64]
        vaddps  ymm3, ymm3, ymmword ptr [rdx + r9 + 96]
        vmovups ymmword ptr [rdi + r9], ymm0
        vmovups ymmword ptr [rdi + r9 + 32], ymm1
        vmovups ymmword ptr [rdi + r9 + 64], ymm2
        vmovups ymmword ptr [rdi + r9 + 96], ymm3
        sub     r9, -128
        cmp     r8, r9
        jne     .LBB0_8
        cmp     ecx, eax
        je      .LBB0_19
        test    al, 28
        je      .LBB0_14
.LBB0_11:
        mov     r8, rcx
        mov     ecx, eax
        and     ecx, 2147483644
.LBB0_12:
        vmovups xmm0, xmmword ptr [rsi + 4*r8]
        vaddps  xmm0, xmm0, xmmword ptr [rdx + 4*r8]
        vmovups xmmword ptr [rdi + 4*r8], xmm0
        add     r8, 4
        cmp     rcx, r8
        jne     .LBB0_12
        cmp     ecx, eax
        je      .LBB0_19
        jmp     .LBB0_14
