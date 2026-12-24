// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/step.c
step:
        mov     w8, w0
        cmp     w0, #2
        mov     w0, w1
        b.gt    .LBB0_5
        cbz     w8, .LBB0_9
        cmp     w8, #1
        b.eq    .LBB0_11
        cmp     w8, #2
        b.ne    .LBB0_13
        mov     w8, #85
        eor     w0, w0, w8
        ret
.LBB0_5:
        cmp     w8, #3
        b.eq    .LBB0_10
        cmp     w8, #4
        b.eq    .LBB0_12
        cmp     w8, #5
        b.ne    .LBB0_13
        lsl     w0, w0, #2
        ret
.LBB0_9:
        add     w0, w0, #1
        ret
.LBB0_10:
        mov     w8, #9363
        movk    w8, #37449, lsl #16
        smull   x8, w0, w8
        add     x8, x0, x8, lsr #32
        asr     w9, w8, #2
        add     w0, w9, w8, lsr #31
        ret
.LBB0_11:
        add     w0, w0, w0, lsl #1
        ret
.LBB0_12:
        neg     w0, w0
.LBB0_13:
        ret
