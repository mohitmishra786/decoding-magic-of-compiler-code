# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/formula.c
sum_of_squares:
        test    edi, edi
        je      .L4
        xor     eax, eax
        xor     edx, edx
.L3:
        mov     ecx, eax
        imul    ecx, eax
        add     eax, 1
        add     edx, ecx
        cmp     edi, eax
        jne     .L3
        mov     eax, edx
        ret
.L4:
        xor     edx, edx
        mov     eax, edx
        ret
