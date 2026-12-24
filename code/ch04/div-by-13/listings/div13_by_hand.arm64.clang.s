// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div.c
div13_by_hand:
        mov     w8, #60495
        lsr     w9, w0, #31
        movk    w8, #20164, lsl #16
        smull   x8, w0, w8
        add     x0, x9, x8, asr #34
        ret
