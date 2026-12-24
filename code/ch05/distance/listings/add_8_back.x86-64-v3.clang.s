# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_8_back:
        cmp     esi, 9
        jl      .LBB1_6
        mov     eax, esi
        lea     rdx, [rax - 8]
        mov     ecx, 8
        cmp     rdx, 8
        jb      .LBB1_5
        mov     rsi, rdx
        and     rsi, -8
        lea     rcx, [rsi + 8]
        vmovdqu ymm0, ymmword ptr [rdi]
        xor     r8d, r8d
.LBB1_3:
        vpaddd  ymm0, ymm0, ymmword ptr [rdi + 4*r8 + 32]
        vmovdqu ymmword ptr [rdi + 4*r8 + 32], ymm0
        add     r8, 8
        cmp     rsi, r8
        jne     .LBB1_3
        cmp     rdx, rsi
        je      .LBB1_6
.LBB1_5:
        mov     edx, dword ptr [rdi + 4*rcx - 32]
        add     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        cmp     rax, rcx
        jne     .LBB1_5
.LBB1_6:
        vzeroupper
        ret
