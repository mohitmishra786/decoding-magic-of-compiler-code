// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/formula.c
multiples_divide:
        udiv    w2, w0, w1
        msub    w1, w2, w1, w0
        cmp     w1, 0
        cinc    w0, w2, ne
        ret
