// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/sites.c
mix_shared:
        eor     w8, w0, w0, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w8, w8, w8, lsl #5
        eor     w8, w8, w8, lsl #13
        eor     w8, w8, w8, lsr #17
        eor     w0, w8, w8, lsl #5
        ret
