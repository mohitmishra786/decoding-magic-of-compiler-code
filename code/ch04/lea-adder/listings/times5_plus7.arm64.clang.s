// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/lea.c
times5_plus7:
        add     w8, w0, w0, lsl #2
        add     w0, w8, #7
        ret
