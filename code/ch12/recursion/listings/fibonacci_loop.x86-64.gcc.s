# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/recursion.c
fibonacci_loop:
        test    edi, edi
        je      .L85
        sub     edi, 1
        mov     eax, 1
        xor     ecx, ecx
.L84:
        mov     edx, eax
        sub     edi, 1
        add     eax, ecx
        mov     ecx, edx
        cmp     edi, -1
        jne     .L84
        mov     eax, edx
        ret
.L85:
        xor     edx, edx
        mov     eax, edx
        ret
