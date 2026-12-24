# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
saxpy:
        test    edx, edx
        jle     .LBB0_19
        mov     eax, edx
        cmp     edx, 4
        jb      .LBB0_2
        lea     rcx, [rdi + 4*rax]
        lea     r8, [rsi + 4*rax]
        cmp     rdi, r8
        setb    r8b
        cmp     rsi, rcx
        setb    cl
        test    r8b, cl
        je      .LBB0_5
.LBB0_2:
        xor     ecx, ecx
.LBB0_14:
        mov     r8d, eax
        sub     r8d, ecx
        mov     rdx, rcx
        and     r8d, 7
        je      .LBB0_17
        mov     rdx, rcx
.LBB0_16:
        vmovss  xmm1, dword ptr [rsi + 4*rdx]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx]
        vmovss  dword ptr [rdi + 4*rdx], xmm1
        inc     rdx
        dec     r8
        jne     .LBB0_16
.LBB0_17:
        sub     rcx, rax
        cmp     rcx, -8
        ja      .LBB0_19
.LBB0_18:
        vmovss  xmm1, dword ptr [rsi + 4*rdx]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx]
        vmovss  dword ptr [rdi + 4*rdx], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 4]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 4]
        vmovss  dword ptr [rdi + 4*rdx + 4], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 8]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 8]
        vmovss  dword ptr [rdi + 4*rdx + 8], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 12]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 12]
        vmovss  dword ptr [rdi + 4*rdx + 12], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 16]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 16]
        vmovss  dword ptr [rdi + 4*rdx + 16], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 20]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 20]
        vmovss  dword ptr [rdi + 4*rdx + 20], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 24]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 24]
        vmovss  dword ptr [rdi + 4*rdx + 24], xmm1
        vmovss  xmm1, dword ptr [rsi + 4*rdx + 28]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi + 4*rdx + 28]
        vmovss  dword ptr [rdi + 4*rdx + 28], xmm1
        add     rdx, 8
        cmp     rax, rdx
        jne     .LBB0_18
.LBB0_19:
        vzeroupper
        ret
.LBB0_5:
        cmp     edx, 32
        jae     .LBB0_7
        xor     ecx, ecx
        jmp     .LBB0_11
.LBB0_7:
        mov     ecx, eax
        and     ecx, 2147483616
        vbroadcastss ymm1, xmm0
        mov     edx, eax
        shr     edx, 5
        and     edx, 67108863
        shl     rdx, 7
        xor     r8d, r8d
.LBB0_8:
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
        jne     .LBB0_8
        cmp     ecx, eax
        je      .LBB0_19
        test    al, 28
        je      .LBB0_14
.LBB0_11:
        mov     rdx, rcx
        mov     ecx, eax
        and     ecx, 2147483644
        vbroadcastss xmm1, xmm0
.LBB0_12:
        vmovups xmm2, xmmword ptr [rsi + 4*rdx]
        vfmadd213ps xmm2, xmm1, xmmword ptr [rdi + 4*rdx]
        vmovups xmmword ptr [rdi + 4*rdx], xmm2
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB0_12
        cmp     ecx, eax
        je      .LBB0_19
        jmp     .LBB0_14
