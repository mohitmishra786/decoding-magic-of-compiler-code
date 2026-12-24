// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div.c
div_any:
        sdiv    w0, w0, w1
        ret
