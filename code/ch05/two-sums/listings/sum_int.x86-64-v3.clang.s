# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/sum.c
sum_int:
        test    esi, esi
        jle     .LBB0_1
        mov     ecx, esi
        cmp     esi, 4
        jae     .LBB0_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_13
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_4:
        cmp     esi, 32
        jae     .LBB0_6
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_10
.LBB0_6:
        mov     edx, ecx
        and     edx, 2147483616
        mov     eax, ecx
        shr     eax, 5
        and     eax, 67108863
        shl     rax, 7
        vpxor   xmm0, xmm0, xmm0
        xor     esi, esi
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB0_7:
        vpaddd  ymm0, ymm0, ymmword ptr [rdi + rsi]
        vpaddd  ymm1, ymm1, ymmword ptr [rdi + rsi + 32]
        vpaddd  ymm2, ymm2, ymmword ptr [rdi + rsi + 64]
        vpaddd  ymm3, ymm3, ymmword ptr [rdi + rsi + 96]
        sub     rsi, -128
        cmp     rax, rsi
        jne     .LBB0_7
        vpaddd  ymm0, ymm1, ymm0
        vpaddd  ymm1, ymm3, ymm2
        vpaddd  ymm0, ymm1, ymm0
        vextracti128 xmm1, ymm0, 1
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     edx, ecx
        je      .LBB0_14
        test    cl, 28
        je      .LBB0_13
.LBB0_10:
        mov     rsi, rdx
        mov     edx, ecx
        and     edx, 2147483644
        vmovd   xmm0, eax
.LBB0_11:
        vpaddd  xmm0, xmm0, xmmword ptr [rdi + 4*rsi]
        add     rsi, 4
        cmp     rdx, rsi
        jne     .LBB0_11
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     edx, ecx
        je      .LBB0_14
.LBB0_13:
        add     eax, dword ptr [rdi + 4*rdx]
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB0_13
.LBB0_14:
        vzeroupper
        ret
