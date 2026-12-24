# Clang 23.1.8, x86-64-v3
# clang++ -std=c++20 -O3 -march=x86-64-v3 -S -masm=intel cpp/add.cc
add_transform:
        test    ecx, ecx
        je      .LBB0_16
        push    r14
        push    rbx
        movsxd  rax, ecx
        lea     rcx, [4*rax]
        add     rcx, -4
        cmp     rcx, 28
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
        je      .LBB0_4
.LBB0_2:
        mov     rcx, rdi
        mov     r8, rdx
        mov     r9, rsi
.LBB0_13:
        lea     rax, [rsi + 4*rax]
        xor     edx, edx
.LBB0_14:
        vmovss  xmm0, dword ptr [r9 + rdx]
        vaddss  xmm0, xmm0, dword ptr [r8 + rdx]
        vmovss  dword ptr [rcx + rdx], xmm0
        lea     rsi, [r9 + rdx]
        add     rsi, 4
        add     rdx, 4
        cmp     rsi, rax
        jne     .LBB0_14
.LBB0_15:
        pop     rbx
        pop     r14
.LBB0_16:
        vzeroupper
        ret
.LBB0_4:
        mov     r10, rcx
        shr     r10, 2
        inc     r10
        movabs  r11, 9223372036854775776
        cmp     rcx, 124
        jae     .LBB0_6
        xor     ebx, ebx
        jmp     .LBB0_10
.LBB0_6:
        mov     rbx, r10
        and     rbx, r11
        lea     rcx, [rdi + 4*rbx]
        lea     r8, [rdx + 4*rbx]
        lea     r9, [rsi + 4*rbx]
        xor     r14d, r14d
.LBB0_7:
        vmovups ymm0, ymmword ptr [rsi + 4*r14]
        vmovups ymm1, ymmword ptr [rsi + 4*r14 + 32]
        vmovups ymm2, ymmword ptr [rsi + 4*r14 + 64]
        vmovups ymm3, ymmword ptr [rsi + 4*r14 + 96]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 4*r14]
        vaddps  ymm1, ymm1, ymmword ptr [rdx + 4*r14 + 32]
        vaddps  ymm2, ymm2, ymmword ptr [rdx + 4*r14 + 64]
        vaddps  ymm3, ymm3, ymmword ptr [rdx + 4*r14 + 96]
        vmovups ymmword ptr [rdi + 4*r14], ymm0
        vmovups ymmword ptr [rdi + 4*r14 + 32], ymm1
        vmovups ymmword ptr [rdi + 4*r14 + 64], ymm2
        vmovups ymmword ptr [rdi + 4*r14 + 96], ymm3
        add     r14, 32
        cmp     rbx, r14
        jne     .LBB0_7
        cmp     r10, rbx
        je      .LBB0_15
        test    r10b, 24
        je      .LBB0_13
.LBB0_10:
        add     r11, 24
        and     r11, r10
        lea     rcx, [rdi + 4*r11]
        lea     r8, [rdx + 4*r11]
        lea     r9, [rsi + 4*r11]
.LBB0_11:
        vmovups ymm0, ymmword ptr [rsi + 4*rbx]
        vaddps  ymm0, ymm0, ymmword ptr [rdx + 4*rbx]
        vmovups ymmword ptr [rdi + 4*rbx], ymm0
        add     rbx, 8
        cmp     r11, rbx
        jne     .LBB0_11
        cmp     r10, r11
        jne     .LBB0_13
        jmp     .LBB0_15
