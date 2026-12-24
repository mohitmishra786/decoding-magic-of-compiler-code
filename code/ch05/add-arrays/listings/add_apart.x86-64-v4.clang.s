# Clang 23.1.8, x86-64-v4
# clang -std=c17 -O3 -march=x86-64-v4 -S -masm=intel c/add.c
add_apart:
        test    ecx, ecx
        jle     .LBB1_13
        mov     eax, ecx
        cmp     ecx, 4
        jae     .LBB1_3
        xor     ecx, ecx
        jmp     .LBB1_12
.LBB1_3:
        cmp     ecx, 32
        jae     .LBB1_5
        xor     ecx, ecx
        jmp     .LBB1_9
.LBB1_5:
        mov     ecx, eax
        and     ecx, 2147483616
        mov     r8d, eax
        shr     r8d, 5
        and     r8d, 67108863
        shl     r8, 7
        xor     r9d, r9d
.LBB1_6:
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
        jne     .LBB1_6
        cmp     ecx, eax
        je      .LBB1_13
        test    al, 28
        je      .LBB1_12
.LBB1_9:
        mov     r8, rcx
        mov     ecx, eax
        and     ecx, 2147483644
.LBB1_10:
        vmovups xmm0, xmmword ptr [rsi + 4*r8]
        vaddps  xmm0, xmm0, xmmword ptr [rdx + 4*r8]
        vmovups xmmword ptr [rdi + 4*r8], xmm0
        add     r8, 4
        cmp     rcx, r8
        jne     .LBB1_10
        cmp     ecx, eax
        je      .LBB1_13
.LBB1_12:
        vmovss  xmm0, dword ptr [rsi + 4*rcx]
        vaddss  xmm0, xmm0, dword ptr [rdx + 4*rcx]
        vmovss  dword ptr [rdi + 4*rcx], xmm0
        inc     rcx
        cmp     rax, rcx
        jne     .LBB1_12
.LBB1_13:
        vzeroupper
        ret
