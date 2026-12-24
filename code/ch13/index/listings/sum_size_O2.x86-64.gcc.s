# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_size:
        test    rdx, rdx
        je      .L15
        add     rdx, rsi
        lea     rax, [rdi+rsi*4]
        lea     rcx, [rdi+rdx*4]
        xor     edx, edx
.L14:
        add     edx, DWORD PTR [rax]
        add     rax, 4
        cmp     rax, rcx
        jne     .L14
        mov     eax, edx
        ret
.L15:
        xor     edx, edx
        mov     eax, edx
        ret
