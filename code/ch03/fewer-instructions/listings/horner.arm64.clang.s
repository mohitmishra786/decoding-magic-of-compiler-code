// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/poly.c
horner:
        ldp     d2, d1, [x0, #48]
        fmadd   d1, d1, d0, d2
        ldp     d3, d2, [x0, #32]
        fmadd   d1, d1, d0, d2
        fmadd   d1, d1, d0, d3
        ldp     d3, d2, [x0, #16]
        fmadd   d1, d1, d0, d2
        fmadd   d1, d1, d0, d3
        ldp     d3, d2, [x0]
        fmadd   d1, d1, d0, d2
        fmadd   d0, d1, d0, d3
        ret
