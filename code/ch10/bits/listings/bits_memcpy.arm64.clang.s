// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bits.c
bits_memcpy:
        fmov    w0, s0
        ret
