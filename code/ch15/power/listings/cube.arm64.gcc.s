// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/power.c
cube:
        mul     w1, w0, w0
        mul     w0, w1, w0
        ret
