# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_next:
        cmp     esi, 2
        jl      .LBB2_8
        lea     eax, [rsi - 1]
        mov     edx, dword ptr [rdi]
        cmp     esi, 33
        jae     .LBB2_3
        xor     ecx, ecx
        jmp     .LBB2_7
.LBB2_3:
        mov     ecx, eax
        and     ecx, 2147483616
        vmovd   xmm0, edx
        vpbroadcastd ymm0, xmm0
        mov     edx, eax
        shr     edx, 5
        and     edx, 67108863
        shl     rdx, 7
        xor     esi, esi
.LBB2_4:
        vmovdqu ymm1, ymmword ptr [rdi + rsi + 4]
        vmovdqu ymm2, ymmword ptr [rdi + rsi + 36]
        vmovdqu ymm3, ymmword ptr [rdi + rsi + 68]
        vperm2i128 ymm4, ymm0, ymm1, 33
        vmovdqu ymm0, ymmword ptr [rdi + rsi + 100]
        vpalignr ymm4, ymm1, ymm4, 12
        vperm2i128 ymm5, ymm1, ymm2, 33
        vpalignr ymm5, ymm2, ymm5, 12
        vperm2i128 ymm6, ymm2, ymm3, 33
        vpalignr ymm6, ymm3, ymm6, 12
        vperm2i128 ymm7, ymm3, ymm0, 33
        vpalignr ymm7, ymm0, ymm7, 12
        vpaddd  ymm1, ymm4, ymm1
        vpaddd  ymm2, ymm5, ymm2
        vpaddd  ymm3, ymm6, ymm3
        vpaddd  ymm4, ymm7, ymm0
        vmovdqu ymmword ptr [rdi + rsi], ymm1
        vmovdqu ymmword ptr [rdi + rsi + 32], ymm2
        vmovdqu ymmword ptr [rdi + rsi + 64], ymm3
        vmovdqu ymmword ptr [rdi + rsi + 96], ymm4
        sub     rsi, -128
        cmp     rdx, rsi
        jne     .LBB2_4
        cmp     ecx, eax
        je      .LBB2_8
        vextracti128 xmm0, ymm0, 1
        vpextrd edx, xmm0, 3
.LBB2_7:
        mov     esi, dword ptr [rdi + 4*rcx + 4]
        add     edx, esi
        mov     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        mov     edx, esi
        cmp     rax, rcx
        jne     .LBB2_7
.LBB2_8:
        vzeroupper
        ret
