// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/divide.c
third:
        fmov    d1, #3.00000000
        fdiv    d0, d0, d1
        ret
