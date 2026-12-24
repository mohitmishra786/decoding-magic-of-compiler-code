# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div8.c
div8_known_positive:
        mov     eax, edi
        sar     eax, 3
        ret
