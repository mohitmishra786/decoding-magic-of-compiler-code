// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/lea.c
two_products:
        add     w8, w0, w0, lsl #3
        sub     w8, w8, w1
        add     w8, w8, w1, lsl #3
        add     w0, w8, #3
        ret
