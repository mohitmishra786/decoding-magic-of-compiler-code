// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/overflow.c
fits_builtin:
        adds    w0, w0, w1
        cset    w1, vc
        cmp     w0, w2
        cset    w0, le
        and     w0, w0, w1
        ret
