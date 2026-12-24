# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/invariant.c
with_product:
        test    rsi, rsi
        je      .L5
        imul    ecx, edx
        lea     r8, [rdi+rsi*4]
        xor     edx, edx
.L4:
        mov     esi, DWORD PTR [rdi]
        mov     eax, esi
        xor     eax, ecx
        add     eax, edx
        test    esi, esi
        cmovg   edx, eax
        add     rdi, 4
        cmp     rdi, r8
        jne     .L4
        mov     eax, edx
        ret
.L5:
        xor     edx, edx
        mov     eax, edx
        ret
