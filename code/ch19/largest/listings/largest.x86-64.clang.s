# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/largest.c
largest:
        movss   xmm0, dword ptr [rdi]
        cmp     rsi, 2
        jb      .LBB0_8
        lea     rdx, [rsi - 1]
        add     rsi, -2
        mov     eax, edx
        and     eax, 3
        mov     ecx, 1
        cmp     rsi, 3
        jb      .LBB0_6
        and     rdx, -4
        xor     ecx, ecx
.LBB0_3:
        movss   xmm1, dword ptr [rdi + 4*rcx + 4]
        maxss   xmm1, xmm0
        movss   xmm0, dword ptr [rdi + 4*rcx + 8]
        maxss   xmm0, xmm1
        movss   xmm1, dword ptr [rdi + 4*rcx + 12]
        maxss   xmm1, xmm0
        movss   xmm0, dword ptr [rdi + 4*rcx + 16]
        maxss   xmm0, xmm1
        add     rcx, 4
        cmp     rdx, rcx
        jne     .LBB0_3
        test    rax, rax
        je      .LBB0_8
        inc     rcx
.LBB0_6:
        lea     rcx, [rdi + 4*rcx]
        xor     edx, edx
.LBB0_7:
        movaps  xmm1, xmm0
        movss   xmm0, dword ptr [rcx + 4*rdx]
        maxss   xmm0, xmm1
        inc     rdx
        cmp     rax, rdx
        jne     .LBB0_7
.LBB0_8:
        ret
