// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/step.c
step_trusting:
        cmp     w0, #2
        b.gt    .LBB1_4
        cbz     w0, .LBB1_7
        cmp     w0, #1
        b.ne    .LBB1_9
        add     w0, w1, w1, lsl #1
        ret
.LBB1_4:
        cmp     w0, #3
        b.eq    .LBB1_8
        cmp     w0, #4
        b.ne    .LBB1_10
        neg     w0, w1
        ret
.LBB1_7:
        add     w0, w1, #1
        ret
.LBB1_8:
        mov     w8, #9363
        movk    w8, #37449, lsl #16
        smull   x8, w1, w8
        add     x8, x1, x8, lsr #32
        asr     w9, w8, #2
        add     w0, w9, w8, lsr #31
        ret
.LBB1_9:
        mov     w8, #85
        eor     w0, w1, w8
        ret
.LBB1_10:
        lsl     w0, w1, #2
        ret
