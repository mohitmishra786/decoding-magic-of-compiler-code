// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div.c
div13:
        mov     w8, #60495
        movk    w8, #20164, lsl #16
        smull   x8, w0, w8
        asr     x9, x8, #34
        add     x0, x9, x8, lsr #63
        ret
