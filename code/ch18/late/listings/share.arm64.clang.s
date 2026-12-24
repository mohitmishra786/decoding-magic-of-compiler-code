// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/late.c
share:
        sdiv    w0, w0, w1
        ret
