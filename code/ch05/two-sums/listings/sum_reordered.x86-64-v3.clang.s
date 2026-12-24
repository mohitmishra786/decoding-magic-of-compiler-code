# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -fopenmp-simd -march=x86-64-v3 -S -masm=intel \
#   c/sum.c
sum_reordered:
        test    esi, esi
        jle     .LBB2_1
        mov     eax, esi
        cmp     esi, 4
        jae     .LBB2_4
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
        jmp     .LBB2_13
.LBB2_1:
        vxorps  xmm0, xmm0, xmm0
        ret
.LBB2_4:
        cmp     esi, 32
        jae     .LBB2_6
        vxorps  xmm0, xmm0, xmm0
        xor     ecx, ecx
        jmp     .LBB2_10
.LBB2_6:
        mov     ecx, eax
        and     ecx, 2147483616
        mov     edx, eax
        shr     edx, 5
        and     edx, 67108863
        shl     rdx, 7
        vbroadcastss ymm0, dword ptr [rip + .LCPI2_0]
        vmovaps ymm1, ymmword ptr [rip + .LCPI2_1]
        xor     esi, esi
        vmovaps ymm2, ymm0
        vmovaps ymm3, ymm0
.LBB2_7:
        vaddps  ymm1, ymm1, ymmword ptr [rdi + rsi]
        vaddps  ymm0, ymm0, ymmword ptr [rdi + rsi + 32]
        vaddps  ymm2, ymm2, ymmword ptr [rdi + rsi + 64]
        vaddps  ymm3, ymm3, ymmword ptr [rdi + rsi + 96]
        sub     rsi, -128
        cmp     rdx, rsi
        jne     .LBB2_7
        vaddps  ymm0, ymm0, ymm1
        vaddps  ymm0, ymm2, ymm0
        vaddps  ymm0, ymm3, ymm0
        vmovshdup xmm1, xmm0
        vaddss  xmm1, xmm0, xmm1
        vshufpd xmm2, xmm0, xmm0, 1
        vaddss  xmm1, xmm1, xmm2
        vshufps xmm2, xmm0, xmm0, 255
        vaddss  xmm1, xmm1, xmm2
        vextractf128 xmm0, ymm0, 1
        vaddss  xmm1, xmm1, xmm0
        vmovshdup xmm2, xmm0
        vaddss  xmm1, xmm1, xmm2
        vshufpd xmm2, xmm0, xmm0, 1
        vaddss  xmm1, xmm1, xmm2
        vshufps xmm0, xmm0, xmm0, 255
        vaddss  xmm0, xmm1, xmm0
        cmp     ecx, eax
        je      .LBB2_14
        test    al, 28
        je      .LBB2_13
.LBB2_10:
        mov     rdx, rcx
        mov     ecx, eax
        and     ecx, 2147483644
        vblendps xmm0, xmm0, xmmword ptr [rip + .LCPI2_2], 14
.LBB2_11:
        vaddps  xmm0, xmm0, xmmword ptr [rdi + 4*rdx]
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB2_11
        vmovshdup xmm1, xmm0
        vaddss  xmm1, xmm0, xmm1
        vshufpd xmm2, xmm0, xmm0, 1
        vaddss  xmm1, xmm1, xmm2
        vshufps xmm0, xmm0, xmm0, 255
        vaddss  xmm0, xmm1, xmm0
        cmp     ecx, eax
        je      .LBB2_14
.LBB2_13:
        vaddss  xmm0, xmm0, dword ptr [rdi + 4*rcx]
        inc     rcx
        cmp     rax, rcx
        jne     .LBB2_13
.LBB2_14:
        vxorps  xmm1, xmm1, xmm1
        vaddss  xmm0, xmm0, xmm1
        vzeroupper
        ret
.LCPI2_0:
        .long   0x80000000
.LCPI2_1:
        .long   0x00000000
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
.LCPI2_2:
        .zero   4
        .long   0x80000000
        .long   0x80000000
        .long   0x80000000
