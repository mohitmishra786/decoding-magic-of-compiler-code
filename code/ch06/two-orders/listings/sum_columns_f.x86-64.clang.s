# Clang 23.1.8, x86-64
# clang -std=c17 -O3 -S -masm=intel c/walk.c
sum_columns_f:
        add     rdi, 12288
        xorps   xmm0, xmm0
        xor     eax, eax
.LBB2_1:
        xor     ecx, ecx
.LBB2_2:
        addss   xmm0, dword ptr [rdi + rcx - 12288]
        addss   xmm0, dword ptr [rdi + rcx - 8192]
        addss   xmm0, dword ptr [rdi + rcx - 4096]
        addss   xmm0, dword ptr [rdi + rcx]
        add     rcx, 16384
        cmp     rcx, 4194304
        jne     .LBB2_2
        inc     rax
        add     rdi, 4
        cmp     rax, 1024
        jne     .LBB2_1
        ret
