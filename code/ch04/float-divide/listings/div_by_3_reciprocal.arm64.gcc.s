// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -freciprocal-math -S c/fdiv.c
div_by_3:
        mov     w0, 43691
        movk    w0, 0x3eaa, lsl 16
        fmov    s31, w0
        fmul    s0, s0, s31
        ret
