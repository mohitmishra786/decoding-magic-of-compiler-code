# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/add.c
add_arrays:
        test    ecx, ecx
        jle     .LBB0_13
        mov     eax, ecx
        cmp     ecx, 12
        jb      .LBB0_2
        mov     rcx, rsi
        sub     rcx, rdi
        cmp     rcx, -31
        setae   cl
        mov     r8, rdx
        sub     r8, rdi
        cmp     r8, -31
        setae   r8b
        or      r8b, cl
        je      .LBB0_5
.LBB0_2:
        xor     ecx, ecx
.LBB0_8:
        mov     r9, rax
        mov     r8, rcx
        and     r9, 3
        je      .LBB0_11
        mov     r8, rcx
.LBB0_10:
        movss   xmm0, dword ptr [rsi + 4*r8]
        addss   xmm0, dword ptr [rdx + 4*r8]
        movss   dword ptr [rdi + 4*r8], xmm0
        inc     r8
        dec     r9
        jne     .LBB0_10
.LBB0_11:
        sub     rcx, rax
        cmp     rcx, -4
        ja      .LBB0_13
.LBB0_12:
        movss   xmm0, dword ptr [rsi + 4*r8]
        addss   xmm0, dword ptr [rdx + 4*r8]
        movss   dword ptr [rdi + 4*r8], xmm0
        movss   xmm0, dword ptr [rsi + 4*r8 + 4]
        addss   xmm0, dword ptr [rdx + 4*r8 + 4]
        movss   dword ptr [rdi + 4*r8 + 4], xmm0
        movss   xmm0, dword ptr [rsi + 4*r8 + 8]
        addss   xmm0, dword ptr [rdx + 4*r8 + 8]
        movss   dword ptr [rdi + 4*r8 + 8], xmm0
        movss   xmm0, dword ptr [rsi + 4*r8 + 12]
        addss   xmm0, dword ptr [rdx + 4*r8 + 12]
        movss   dword ptr [rdi + 4*r8 + 12], xmm0
        add     r8, 4
        cmp     rax, r8
        jne     .LBB0_12
        jmp     .LBB0_13
.LBB0_5:
        mov     ecx, eax
        and     ecx, 2147483640
        mov     r8d, eax
        shr     r8d, 3
        and     r8d, 268435455
        shl     r8, 5
        xor     r9d, r9d
.LBB0_6:
        movups  xmm0, xmmword ptr [rsi + r9]
        movups  xmm1, xmmword ptr [rsi + r9 + 16]
        movups  xmm2, xmmword ptr [rdx + r9]
        addps   xmm2, xmm0
        movups  xmm0, xmmword ptr [rdx + r9 + 16]
        addps   xmm0, xmm1
        movups  xmmword ptr [rdi + r9], xmm2
        movups  xmmword ptr [rdi + r9 + 16], xmm0
        add     r9, 32
        cmp     r8, r9
        jne     .LBB0_6
        cmp     ecx, eax
        jne     .LBB0_8
.LBB0_13:
        ret
