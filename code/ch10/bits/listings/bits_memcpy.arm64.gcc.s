// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bits.c
bits_memcpy:
        fmov    w0, s0
        ret
