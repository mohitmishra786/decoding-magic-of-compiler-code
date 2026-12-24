# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_int:
        test    edx, edx
        jle     .LBB0_1
        movsxd  rsi, esi
        mov     r8d, edx
        mov     ecx, r8d
        and     ecx, 7
        cmp     edx, 8
        jae     .LBB0_8
        xor     edx, edx
        xor     eax, eax
        jmp     .LBB0_5
.LBB0_1:
        xor     eax, eax
        ret
.LBB0_8:
        and     r8d, 2147483640
        lea     r9, [rdi + 4*rsi]
        add     r9, 28
        xor     edx, edx
        xor     eax, eax
.LBB0_9:
        add     eax, dword ptr [r9 + 4*rdx - 28]
        add     eax, dword ptr [r9 + 4*rdx - 24]
        add     eax, dword ptr [r9 + 4*rdx - 20]
        add     eax, dword ptr [r9 + 4*rdx - 16]
        add     eax, dword ptr [r9 + 4*rdx - 12]
        add     eax, dword ptr [r9 + 4*rdx - 8]
        add     eax, dword ptr [r9 + 4*rdx - 4]
        add     eax, dword ptr [r9 + 4*rdx]
        add     rdx, 8
        cmp     r8, rdx
        jne     .LBB0_9
        test    rcx, rcx
        je      .LBB0_7
.LBB0_5:
        shl     rsi, 2
        lea     rdx, [rsi + 4*rdx]
        add     rdi, rdx
        xor     edx, edx
.LBB0_6:
        add     eax, dword ptr [rdi + 4*rdx]
        inc     rdx
        cmp     rcx, rdx
        jne     .LBB0_6
.LBB0_7:
        ret
