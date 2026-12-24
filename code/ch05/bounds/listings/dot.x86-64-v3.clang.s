# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/dot.c
dot:
        test    edx, edx
        jle     .LBB0_1
        mov     ecx, edx
        cmp     edx, 4
        jae     .LBB0_4
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_13
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_4:
        cmp     edx, 32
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
        xor     r8d, r8d
        vpxor   xmm1, xmm1, xmm1
        vpxor   xmm2, xmm2, xmm2
        vpxor   xmm3, xmm3, xmm3
.LBB0_7:
        vmovdqu ymm4, ymmword ptr [rsi + r8]
        vmovdqu ymm5, ymmword ptr [rsi + r8 + 32]
        vmovdqu ymm6, ymmword ptr [rsi + r8 + 64]
        vpmulld ymm4, ymm4, ymmword ptr [rdi + r8]
        vmovdqu ymm7, ymmword ptr [rsi + r8 + 96]
        vpmulld ymm5, ymm5, ymmword ptr [rdi + r8 + 32]
        vpaddd  ymm0, ymm4, ymm0
        vpmulld ymm4, ymm6, ymmword ptr [rdi + r8 + 64]
        vpaddd  ymm1, ymm5, ymm1
        vpmulld ymm5, ymm7, ymmword ptr [rdi + r8 + 96]
        vpaddd  ymm2, ymm4, ymm2
        vpaddd  ymm3, ymm5, ymm3
        sub     r8, -128
        cmp     rax, r8
        jne     .LBB0_7
        vpaddd  ymm0, ymm1, ymm0
        vpaddd  ymm0, ymm2, ymm0
        vpaddd  ymm0, ymm3, ymm0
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
        mov     r8, rdx
        mov     edx, ecx
        and     edx, 2147483644
        vmovd   xmm0, eax
.LBB0_11:
        vmovdqu xmm1, xmmword ptr [rsi + 4*r8]
        vpmulld xmm1, xmm1, xmmword ptr [rdi + 4*r8]
        vpaddd  xmm0, xmm1, xmm0
        add     r8, 4
        cmp     rdx, r8
        jne     .LBB0_11
        vpshufd xmm1, xmm0, 238
        vpaddd  xmm0, xmm0, xmm1
        vpshufd xmm1, xmm0, 85
        vpaddd  xmm0, xmm0, xmm1
        vmovd   eax, xmm0
        cmp     edx, ecx
        je      .LBB0_14
.LBB0_13:
        mov     r8d, dword ptr [rsi + 4*rdx]
        imul    r8d, dword ptr [rdi + 4*rdx]
        add     eax, r8d
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB0_13
.LBB0_14:
        vzeroupper
        ret
