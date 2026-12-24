# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
linear_count:
        test    esi, esi
        jle     .LBB1_1
        mov     ecx, esi
        cmp     esi, 4
        jae     .LBB1_4
        xor     esi, esi
        xor     eax, eax
        jmp     .LBB1_13
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_4:
        vmovd   xmm0, edx
        cmp     esi, 32
        jae     .LBB1_6
        xor     esi, esi
        xor     eax, eax
        jmp     .LBB1_10
.LBB1_6:
        mov     esi, ecx
        and     esi, 2147483616
        vpbroadcastd ymm1, xmm0
        mov     eax, ecx
        shr     eax, 5
        and     eax, 67108863
        shl     rax, 7
        vpxor   xmm2, xmm2, xmm2
        xor     r8d, r8d
        vpxor   xmm3, xmm3, xmm3
        vpxor   xmm4, xmm4, xmm4
        vpxor   xmm5, xmm5, xmm5
.LBB1_7:
        vpcmpgtd ymm6, ymm1, ymmword ptr [rdi + r8]
        vpsubd  ymm2, ymm2, ymm6
        vpcmpgtd ymm6, ymm1, ymmword ptr [rdi + r8 + 32]
        vpsubd  ymm3, ymm3, ymm6
        vpcmpgtd ymm6, ymm1, ymmword ptr [rdi + r8 + 64]
        vpcmpgtd ymm7, ymm1, ymmword ptr [rdi + r8 + 96]
        vpsubd  ymm4, ymm4, ymm6
        vpsubd  ymm5, ymm5, ymm7
        sub     r8, -128
        cmp     rax, r8
        jne     .LBB1_7
        vpaddd  ymm1, ymm3, ymm2
        vpaddd  ymm2, ymm5, ymm4
        vpaddd  ymm1, ymm2, ymm1
        vextracti128 xmm2, ymm1, 1
        vpaddd  xmm1, xmm1, xmm2
        vpshufd xmm2, xmm1, 238
        vpaddd  xmm1, xmm1, xmm2
        vpshufd xmm2, xmm1, 85
        vpaddd  xmm1, xmm1, xmm2
        vmovd   eax, xmm1
        cmp     esi, ecx
        je      .LBB1_14
        test    cl, 28
        je      .LBB1_13
.LBB1_10:
        mov     r8, rsi
        mov     esi, ecx
        and     esi, 2147483644
        vmovd   xmm1, eax
        vpbroadcastd xmm0, xmm0
.LBB1_11:
        vpcmpgtd xmm2, xmm0, xmmword ptr [rdi + 4*r8]
        vpsubd  xmm1, xmm1, xmm2
        add     r8, 4
        cmp     rsi, r8
        jne     .LBB1_11
        vpshufd xmm0, xmm1, 238
        vpaddd  xmm0, xmm1, xmm0
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     esi, ecx
        je      .LBB1_14
.LBB1_13:
        xor     r8d, r8d
        cmp     dword ptr [rdi + 4*rsi], edx
        setl    r8b
        add     eax, r8d
        inc     rsi
        cmp     rcx, rsi
        jne     .LBB1_13
.LBB1_14:
        vzeroupper
        ret
