// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-strict-aliasing -S c/counter.c
other_type:
        mov     w2, 1
        fmov    s31, 2.0e+0
        str     w2, [x0]
        str     s31, [x1]
        ldr     w0, [x0]
        ret
