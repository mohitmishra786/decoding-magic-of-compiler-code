# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/overflow.c
twice_half:
        mov     eax, edi
        ret
