# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/invariant.c
with_quotient:
        mov     r8d, edx
        test    rsi, rsi
        je      .L12
        lea     r10, [rdi+rsi*4]
        xor     r9d, r9d
.L11:
        mov     esi, DWORD PTR [rdi]
        test    esi, esi
        jle     .L10
        mov     eax, r8d
        cdq
        idiv    ecx
        xor     eax, esi
        add     r9d, eax
.L10:
        add     rdi, 4
        cmp     rdi, r10
        jne     .L11
        mov     eax, r9d
        ret
.L12:
        xor     r9d, r9d
        mov     eax, r9d
        ret
