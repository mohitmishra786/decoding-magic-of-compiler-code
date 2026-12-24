# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_unsigned:
        test    edx, edx
        je      .LBB1_1
        mov     r8d, edx
        mov     ecx, r8d
        and     ecx, 3
        cmp     edx, 4
        jae     .LBB1_8
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB1_5
.LBB1_1:
        xor     eax, eax
        ret
.LBB1_8:
        and     r8d, -4
        xor     edx, edx
        mov     r9d, esi
        xor     eax, eax
.LBB1_9:
        mov     r10d, r9d
        add     eax, dword ptr [rdi + 4*r10]
        lea     r10d, [r9 + 1]
        add     eax, dword ptr [rdi + 4*r10]
        lea     r10d, [r9 + 2]
        add     eax, dword ptr [rdi + 4*r10]
        lea     r10d, [r9 + 3]
        add     eax, dword ptr [rdi + 4*r10]
        add     rdx, 4
        add     r9d, 4
        cmp     r8, rdx
        jne     .LBB1_9
        test    rcx, rcx
        je      .LBB1_7
.LBB1_5:
        add     esi, edx
.LBB1_6:
        mov     edx, esi
        add     eax, dword ptr [rdi + 4*rdx]
        inc     esi
        dec     rcx
        jne     .LBB1_6
.LBB1_7:
        ret
