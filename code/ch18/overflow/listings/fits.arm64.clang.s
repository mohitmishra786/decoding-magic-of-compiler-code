// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/overflow.c
fits:
        cmn     w1, #1
        add     w8, w1, w0
        ccmp    w8, w2, #0, gt
        cset    w0, le
        ret
