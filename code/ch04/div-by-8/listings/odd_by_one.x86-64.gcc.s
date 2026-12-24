# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div8.c
odd_by_one:
        mov     eax, edi
        shr     eax, 31
        add     edi, eax
        and     edi, 1
        sub     edi, eax
        xor     eax, eax
        cmp     edi, 1
        sete    al
        ret
