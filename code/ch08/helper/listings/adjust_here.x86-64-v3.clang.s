# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/helper.c
adjust_here:
        test    esi, esi
        jle     .LBB0_13
        mov     eax, esi
        cmp     esi, 4
        jae     .LBB0_3
        xor     ecx, ecx
        jmp     .LBB0_12
.LBB0_3:
        cmp     esi, 32
        jae     .LBB0_5
        xor     ecx, ecx
        jmp     .LBB0_9
.LBB0_5:
        mov     ecx, eax
        and     ecx, 2147483616
        mov     edx, eax
        shr     edx, 5
        and     edx, 67108863
        shl     rdx, 7
        xor     esi, esi
.LBB0_6:
        vmovdqu ymm0, ymmword ptr [rdi + rsi]
        vmovdqu ymm1, ymmword ptr [rdi + rsi + 32]
        vmovdqu ymm2, ymmword ptr [rdi + rsi + 64]
        vmovdqu ymm3, ymmword ptr [rdi + rsi + 96]
        vpsrld  ymm4, ymm0, 2
        vpsrld  ymm5, ymm1, 2
        vpsrld  ymm6, ymm2, 2
        vpsrld  ymm7, ymm3, 2
        vpaddd  ymm0, ymm4, ymm0
        vpaddd  ymm1, ymm5, ymm1
        vpaddd  ymm2, ymm6, ymm2
        vpaddd  ymm3, ymm7, ymm3
        vmovdqu ymmword ptr [rdi + rsi], ymm0
        vmovdqu ymmword ptr [rdi + rsi + 32], ymm1
        vmovdqu ymmword ptr [rdi + rsi + 64], ymm2
        vmovdqu ymmword ptr [rdi + rsi + 96], ymm3
        sub     rsi, -128
        cmp     rdx, rsi
        jne     .LBB0_6
        cmp     ecx, eax
        je      .LBB0_13
        test    al, 28
        je      .LBB0_12
.LBB0_9:
        mov     rdx, rcx
        mov     ecx, eax
        and     ecx, 2147483644
.LBB0_10:
        vmovdqu xmm0, xmmword ptr [rdi + 4*rdx]
        vpsrld  xmm1, xmm0, 2
        vpaddd  xmm0, xmm1, xmm0
        vmovdqu xmmword ptr [rdi + 4*rdx], xmm0
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB0_10
        cmp     ecx, eax
        je      .LBB0_13
.LBB0_12:
        mov     edx, dword ptr [rdi + 4*rcx]
        mov     esi, edx
        shr     esi, 2
        add     esi, edx
        mov     dword ptr [rdi + 4*rcx], esi
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_12
.LBB0_13:
        vzeroupper
        ret
