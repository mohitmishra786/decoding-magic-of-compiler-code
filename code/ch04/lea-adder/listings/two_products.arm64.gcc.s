// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/lea.c
two_products:
        add     w0, w0, w0, lsl 3
        add     w0, w0, w1, lsl 3
        sub     w0, w0, w1
        add     w0, w0, 3
        ret
