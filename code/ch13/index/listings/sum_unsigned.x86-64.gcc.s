# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/index.c
sum_unsigned:
        test    edx, edx
        je      .L12
        add     edx, esi
        xor     eax, eax
.L11:
        mov     ecx, esi
        add     esi, 1
        add     eax, DWORD PTR [rdi+rcx*4]
        cmp     edx, esi
        jne     .L11
        ret
.L12:
        xor     eax, eax
        ret
