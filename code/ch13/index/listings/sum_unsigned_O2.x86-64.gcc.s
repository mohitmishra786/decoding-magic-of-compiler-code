# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_unsigned:
        test    edx, edx
        je      .L10
        add     edx, esi
        xor     eax, eax
.L9:
        mov     ecx, esi
        add     esi, 1
        add     eax, DWORD PTR [rdi+rcx*4]
        cmp     edx, esi
        jne     .L9
        ret
.L10:
        xor     eax, eax
        ret
