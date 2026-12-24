// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div.c
udiv13:
        mov     w8, #60495
        movk    w8, #20164, lsl #16
        umull   x8, w0, w8
        lsr     x0, x8, #34
        ret
