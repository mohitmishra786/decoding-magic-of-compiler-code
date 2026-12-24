// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bits.c
bits_union:
        fmov    w0, s0
        ret
