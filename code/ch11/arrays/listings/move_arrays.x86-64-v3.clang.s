# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/particles.c
move_arrays:
        test    esi, esi
        jle     .LBB1_19
        mov     rax, qword ptr [rdi]
        mov     rcx, qword ptr [rdi + 24]
        mov     edx, esi
        cmp     esi, 4
        jb      .LBB1_2
        lea     rdi, [rax + 4*rdx]
        lea     r8, [rcx + 4*rdx]
        cmp     rax, r8
        setb    r8b
        cmp     rcx, rdi
        setb    dil
        test    r8b, dil
        je      .LBB1_5
.LBB1_2:
        xor     esi, esi
.LBB1_14:
        mov     r8d, edx
        sub     r8d, esi
        mov     rdi, rsi
        and     r8d, 7
        je      .LBB1_17
        mov     rdi, rsi
.LBB1_16:
        vmovss  xmm1, dword ptr [rcx + 4*rdi]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi]
        vmovss  dword ptr [rax + 4*rdi], xmm1
        inc     rdi
        dec     r8
        jne     .LBB1_16
.LBB1_17:
        sub     rsi, rdx
        cmp     rsi, -8
        ja      .LBB1_19
.LBB1_18:
        vmovss  xmm1, dword ptr [rcx + 4*rdi]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi]
        vmovss  dword ptr [rax + 4*rdi], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 4]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 4]
        vmovss  dword ptr [rax + 4*rdi + 4], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 8]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 8]
        vmovss  dword ptr [rax + 4*rdi + 8], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 12]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 12]
        vmovss  dword ptr [rax + 4*rdi + 12], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 16]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 16]
        vmovss  dword ptr [rax + 4*rdi + 16], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 20]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 20]
        vmovss  dword ptr [rax + 4*rdi + 20], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 24]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 24]
        vmovss  dword ptr [rax + 4*rdi + 24], xmm1
        vmovss  xmm1, dword ptr [rcx + 4*rdi + 28]
        vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rdi + 28]
        vmovss  dword ptr [rax + 4*rdi + 28], xmm1
        add     rdi, 8
        cmp     rdx, rdi
        jne     .LBB1_18
.LBB1_19:
        vzeroupper
        ret
.LBB1_5:
        cmp     esi, 32
        jae     .LBB1_7
        xor     esi, esi
        jmp     .LBB1_11
.LBB1_7:
        mov     esi, edx
        and     esi, 2147483616
        vbroadcastss ymm1, xmm0
        mov     edi, edx
        shr     edi, 5
        and     edi, 67108863
        shl     rdi, 7
        xor     r8d, r8d
.LBB1_8:
        vmovups ymm2, ymmword ptr [rcx + r8]
        vmovups ymm3, ymmword ptr [rcx + r8 + 32]
        vmovups ymm4, ymmword ptr [rcx + r8 + 64]
        vmovups ymm5, ymmword ptr [rcx + r8 + 96]
        vfmadd213ps ymm2, ymm1, ymmword ptr [rax + r8]
        vfmadd213ps ymm3, ymm1, ymmword ptr [rax + r8 + 32]
        vfmadd213ps ymm4, ymm1, ymmword ptr [rax + r8 + 64]
        vfmadd213ps ymm5, ymm1, ymmword ptr [rax + r8 + 96]
        vmovups ymmword ptr [rax + r8], ymm2
        vmovups ymmword ptr [rax + r8 + 32], ymm3
        vmovups ymmword ptr [rax + r8 + 64], ymm4
        vmovups ymmword ptr [rax + r8 + 96], ymm5
        sub     r8, -128
        cmp     rdi, r8
        jne     .LBB1_8
        cmp     esi, edx
        je      .LBB1_19
        test    dl, 28
        je      .LBB1_14
.LBB1_11:
        mov     rdi, rsi
        mov     esi, edx
        and     esi, 2147483644
        vbroadcastss xmm1, xmm0
.LBB1_12:
        vmovups xmm2, xmmword ptr [rcx + 4*rdi]
        vfmadd213ps xmm2, xmm1, xmmword ptr [rax + 4*rdi]
        vmovups xmmword ptr [rax + 4*rdi], xmm2
        add     rdi, 4
        cmp     rsi, rdi
        jne     .LBB1_12
        cmp     esi, edx
        je      .LBB1_19
        jmp     .LBB1_14
