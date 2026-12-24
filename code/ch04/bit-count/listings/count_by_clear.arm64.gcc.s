// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bits.c
count_by_clear:
        fmov    s31, w0
        cnt     v31.8b, v31.8b
        addv    b31, v31.8b
        fmov    w0, s31
        ret
