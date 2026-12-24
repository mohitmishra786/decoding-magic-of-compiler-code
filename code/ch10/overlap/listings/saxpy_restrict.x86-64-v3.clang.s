# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
saxpy_restrict:
        test    edx, edx
        jle     .LBB1_13
        mov     eax, edx
        cmp     edx, 4
        jae     .LBB1_3
        xor     ecx, ecx
        jmp     .LBB1_12
.LBB1_3:
        cmp     edx, 32
        jae     .LBB1_5
        xor     ecx, ecx
        jmp     .LBB1_9
.LBB1_5:
        mov     ecx, eax
        and     ecx, 2147483616
        vbroadcastss ymm1, xmm0
        mov     edx, eax
        shr     edx, 5
        and     edx, 67108863
        shl     rdx, 7
        xor     r8d, r8d
.LBB1_6:
        vmovups ymm2, ymmword ptr [rsi + r8]
        vmovups ymm3, ymmword ptr [rsi + r8 + 32]
        vmovups ymm4, ymmword ptr [rsi + r8 + 64]
        vmovups ymm5, ymmword ptr [rsi + r8 + 96]
        vfmadd213ps ymm2, ymm1, ymmword ptr [rdi + r8]
        vfmadd213ps ymm3, ymm1, ymmword ptr [rdi + r8 + 32]
        vfmadd213ps ymm4, ymm1, ymmword ptr [rdi + r8 + 64]
        vfmadd213ps ymm5, ymm1, ymmword ptr [rdi + r8 + 96]
        vmovups ymmword ptr [rdi + r8], ymm2
        vmovups ymmword ptr [rdi + r8 + 32], ymm3
        vmovups ymmword ptr [rdi + r8 + 64], ymm4
        vmovups ymmword ptr [rdi + r8 + 96], ymm5
        sub     r8, -128
        cmp     rdx, r8
        jne     .LBB1_6
        cmp     ecx, eax
        je      .LBB1_13
        test    al, 28
        je      .LBB1_12
.LBB1_9:
        mov     rdx, rcx
        mov     ecx, eax
        and     ecx, 2147483644
        vbroadcastss xmm1, xmm0
.LBB1_10:
        vmovups xmm2, xmmword ptr [rsi + 4*rdx]
        vfmadd213ps xmm2, xmm1, xmmword ptr [rdi + 4*rdx]
        vmovups xmmword ptr [rdi + 4*rdx], xmm2
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB1_10
        cmp     ecx, eax
        je      .LBB1_13
.LBB1_12:
        vmovss  xmm1, dword ptr [rsi + 4*rcx]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rcx]
        vmovss  dword ptr [rdi + 4*rcx], xmm1
        inc     rcx
        cmp     rax, rcx
        jne     .LBB1_12
.LBB1_13:
        vzeroupper
        ret
