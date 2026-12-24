// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/pick.c
larger:
        cmp     w1, w0
        csel    w0, w1, w0, ge
        ret
