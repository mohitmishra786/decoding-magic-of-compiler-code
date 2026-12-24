// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/poly.c
horner:
        ldp     d4, d5, [x0, 48]
        ldp     d2, d3, [x0, 32]
        fmul    d5, d0, d5
        ldp     d30, d1, [x0, 16]
        ldp     d29, d31, [x0]
        fadd    d4, d5, d4
        fmul    d4, d4, d0
        fadd    d3, d4, d3
        fmul    d3, d3, d0
        fadd    d2, d3, d2
        fmul    d2, d2, d0
        fadd    d1, d2, d1
        fmul    d1, d1, d0
        fadd    d30, d1, d30
        fmul    d30, d30, d0
        fadd    d31, d30, d31
        fmul    d0, d31, d0
        fadd    d0, d0, d29
        ret
