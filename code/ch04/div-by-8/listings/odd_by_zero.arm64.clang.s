// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div8.c
odd_by_zero:
        and     w0, w0, #0x1
        ret
