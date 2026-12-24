# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_size:
        test    rdx, rdx
        je      .LBB2_1
        mov     ecx, edx
        and     ecx, 7
        cmp     rdx, 8
        jae     .LBB2_8
        xor     r8d, r8d
        xor     eax, eax
        jmp     .LBB2_5
.LBB2_1:
        xor     eax, eax
        ret
.LBB2_8:
        and     rdx, -8
        lea     r9, [rdi + 4*rsi]
        add     r9, 28
        xor     r8d, r8d
        xor     eax, eax
.LBB2_9:
        add     eax, dword ptr [r9 + 4*r8 - 28]
        add     eax, dword ptr [r9 + 4*r8 - 24]
        add     eax, dword ptr [r9 + 4*r8 - 20]
        add     eax, dword ptr [r9 + 4*r8 - 16]
        add     eax, dword ptr [r9 + 4*r8 - 12]
        add     eax, dword ptr [r9 + 4*r8 - 8]
        add     eax, dword ptr [r9 + 4*r8 - 4]
        add     eax, dword ptr [r9 + 4*r8]
        add     r8, 8
        cmp     rdx, r8
        jne     .LBB2_9
        test    rcx, rcx
        je      .LBB2_7
.LBB2_5:
        shl     rsi, 2
        lea     rdx, [rsi + 4*r8]
        add     rdi, rdx
        xor     edx, edx
.LBB2_6:
        add     eax, dword ptr [rdi + 4*rdx]
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB2_6
.LBB2_7:
        ret
