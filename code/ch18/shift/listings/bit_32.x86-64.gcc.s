# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/shift.c
bit_32:
        xor     eax, eax
        ret
