// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S whole/together.c
run:
        sub     sp, sp, #64
        movi    v0.2d, #0000000000000000
        mov     w11, wzr
        mov     x9, sp
        mov     w10, #3
        str     xzr, [sp, #56]
        str     x1, [sp]
        stur    q0, [sp, #40]
        stur    q0, [sp, #24]
        stur    q0, [sp, #8]
        b       .LBB2_2
.LBB2_1:
        ldr     x8, [x9, x14, lsl #3]
        asr     x8, x8, #1
        str     x8, [x9, x12, lsl #3]
.LBB2_2:
        add     x8, x0, w11, sxtw #3
        add     w11, w11, #1
        ldr     w17, [x8, #4]
        ldrb    w13, [x8]
        ldrb    w12, [x8, #1]
        ldrb    w14, [x8, #2]
        ldrb    w15, [x8, #3]
        mov     x8, #-2
        sxtw    x16, w17
        cmp     w13, #3
        b.le    .LBB2_6
        cmp     w13, #5
        b.le    .LBB2_10
        cmp     w13, #6
        b.eq    .LBB2_16
        cmp     w13, #7
        mov     w11, w17
        b.eq    .LBB2_2
        b       .LBB2_21
.LBB2_6:
        cmp     w13, #1
        b.gt    .LBB2_13
        cbz     w13, .LBB2_17
        cmp     w13, #1
        b.ne    .LBB2_23
        ldr     x8, [x9, x14, lsl #3]
        ldr     x13, [x9, x15, lsl #3]
        adds    x8, x8, x13
        str     x8, [x9, x12, lsl #3]
        b.vc    .LBB2_2
        b       .LBB2_20
.LBB2_10:
        cmp     w13, #4
        b.eq    .LBB2_1
        cmp     w13, #5
        b.ne    .LBB2_23
        ldr     x8, [x9, x14, lsl #3]
        ldr     x13, [x9, x15, lsl #3]
        cmp     x8, x13
        cset    w8, lt
        str     x8, [x9, x12, lsl #3]
        b       .LBB2_2
.LBB2_13:
        cmp     w13, #2
        b.eq    .LBB2_18
        cmp     w13, #3
        b.ne    .LBB2_23
        ldr     x8, [x9, x14, lsl #3]
        and     x8, x8, #0x1
        str     x8, [x9, x12, lsl #3]
        b       .LBB2_2
.LBB2_16:
        ldr     x8, [x9, x12, lsl #3]
        cmp     x8, #0
        csel    w11, w11, w16, eq
        b       .LBB2_2
.LBB2_17:
        str     x16, [x9, x12, lsl #3]
        b       .LBB2_2
.LBB2_18:
        ldr     x8, [x9, x14, lsl #3]
        smulh   x13, x8, x10
        add     x8, x8, x8, lsl #1
        cmp     x13, x8, asr #63
        b.ne    .LBB2_20
        adds    x8, x8, #1
        str     x8, [x9, x12, lsl #3]
        b.vc    .LBB2_2
.LBB2_20:
        mov     x8, #-1
        b       .LBB2_23
.LBB2_21:
        cmp     w13, #8
        b.ne    .LBB2_23
        mov     x8, sp
        ldr     x8, [x8, x12, lsl #3]
.LBB2_23:
        mov     x0, x8
        add     sp, sp, #64
        ret
