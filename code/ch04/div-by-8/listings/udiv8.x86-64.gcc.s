# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div8.c
udiv8:
        mov     eax, edi
        shr     eax, 3
        ret
