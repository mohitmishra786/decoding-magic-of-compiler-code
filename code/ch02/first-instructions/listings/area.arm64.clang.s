// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
area:
        mul     w0, w1, w0
        ret
