// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div8.c
div8:
        add     w1, w0, 7
        cmp     w0, 0
        csel    w0, w1, w0, lt
        asr     w0, w0, 3
        ret
