// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
area:
        mul     w0, w0, w1
        ret
