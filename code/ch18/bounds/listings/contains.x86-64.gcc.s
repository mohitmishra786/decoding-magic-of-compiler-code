# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bounds.c
contains:
        mov     eax, 1
        ret
