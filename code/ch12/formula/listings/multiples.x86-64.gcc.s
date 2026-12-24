# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/formula.c
multiples:
        mov     r8d, edi
        test    edi, edi
        je      .L10
        xor     ecx, ecx
        xor     edi, edi
.L9:
        mov     eax, ecx
        xor     edx, edx
        div     esi
        cmp     edx, 1
        adc     edi, 0
        add     ecx, 1
        cmp     r8d, ecx
        jne     .L9
        mov     eax, edi
        ret
.L10:
        xor     edi, edi
        mov     eax, edi
        ret
