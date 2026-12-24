// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div.c
mod13:
        mov     w8, #60495
        movk    w8, #20164, lsl #16
        smull   x8, w0, w8
        asr     x9, x8, #34
        add     x8, x9, x8, lsr #63
        mov     w9, #13
        msub    w0, w8, w9, w0
        ret
