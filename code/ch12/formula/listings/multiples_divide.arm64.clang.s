// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/formula.c
multiples_divide:
        udiv    w8, w0, w1
        msub    w9, w8, w1, w0
        cmp     w9, #0
        cinc    w0, w8, ne
        ret
