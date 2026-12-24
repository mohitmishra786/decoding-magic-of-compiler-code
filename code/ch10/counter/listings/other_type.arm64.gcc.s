// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counter.c
other_type:
        mov     x2, x0
        fmov    s31, 2.0e+0
        mov     w0, 1
        str     w0, [x2]
        str     s31, [x1]
        ret
