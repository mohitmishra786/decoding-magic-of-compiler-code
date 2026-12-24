// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/poly.c
estrin:
        ldp     d1, d2, [x0]
        ldp     d3, d4, [x0, #16]
        ldp     d5, d6, [x0, #32]
        fmadd   d1, d2, d0, d1
        ldp     d2, d7, [x0, #48]
        fmadd   d3, d4, d0, d3
        fmul    d4, d0, d0
        fmadd   d5, d6, d0, d5
        fmadd   d0, d7, d0, d2
        fmul    d2, d4, d4
        fmadd   d1, d3, d4, d1
        fmadd   d0, d0, d4, d5
        fmadd   d0, d0, d2, d1
        ret
