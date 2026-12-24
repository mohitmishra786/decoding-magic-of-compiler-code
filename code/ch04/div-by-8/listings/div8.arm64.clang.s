// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div8.c
div8:
        add     w8, w0, #7
        cmp     w0, #0
        csel    w8, w8, w0, mi
        asr     w0, w8, #3
        ret
