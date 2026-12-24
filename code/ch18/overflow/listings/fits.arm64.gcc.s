// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/overflow.c
fits:
        add     w1, w0, w1
        cmp     w1, w2
        ccmp    w0, w1, 0, le
        cset    w0, le
        ret
