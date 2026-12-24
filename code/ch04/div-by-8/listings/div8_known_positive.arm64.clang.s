// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div8.c
div8_known_positive:
        lsr     w0, w0, #3
        ret
