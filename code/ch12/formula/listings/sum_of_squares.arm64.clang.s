// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/formula.c
sum_of_squares:
        cbz     w0, .LBB0_2
        sub     w8, w0, #1
        sub     w9, w0, #2
        mov     w10, #21846
        umull   x8, w8, w9
        sub     w9, w0, #3
        movk    w10, #21845, lsl #16
        mul     w9, w8, w9
        lsr     x8, x8, #1
        add     w8, w8, w8, lsl #1
        lsr     w9, w9, #1
        madd    w9, w9, w10, w0
        add     w8, w9, w8
        sub     w0, w8, #1
.LBB0_2:
        ret
