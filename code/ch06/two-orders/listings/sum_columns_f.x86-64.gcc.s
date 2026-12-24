# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/walk.c
sum_columns_f:
        lea     rdx, [rdi+4194304]
        lea     rcx, [rdi+4198400]
        pxor    xmm0, xmm0
.L13:
        lea     rax, [rdx-4194304]
.L14:
        addss   xmm0, DWORD PTR [rax]
        add     rax, 8192
        addss   xmm0, DWORD PTR [rax-4096]
        cmp     rax, rdx
        jne     .L14
        lea     rdx, [rax+4]
        cmp     rdx, rcx
        jne     .L13
        ret
