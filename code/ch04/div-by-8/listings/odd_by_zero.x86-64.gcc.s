# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div8.c
odd_by_zero:
        mov     eax, edi
        and     eax, 1
        ret
