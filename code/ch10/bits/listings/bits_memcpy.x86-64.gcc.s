# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bits.c
bits_memcpy:
        movd    eax, xmm0
        ret
