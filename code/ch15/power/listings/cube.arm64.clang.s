// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/power.c
cube:
        mul     w8, w0, w0
        mul     w0, w8, w0
        ret
