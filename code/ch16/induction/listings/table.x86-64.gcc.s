# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/induction.c
table:
        test    rsi, rsi
        je      .L1
        lea     rcx, [rdi+rsi*4]
        mov     eax, 5
.L3:
        mov     DWORD PTR [rdi], eax
        add     rdi, 4
        add     eax, edx
        cmp     rdi, rcx
        jne     .L3
.L1:
        ret
