// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bits.c
count_by_clear:
        fmov    s0, w0
        cnt     v0.8b, v0.8b
        addv    b0, v0.8b
        fmov    w0, s0
        ret
