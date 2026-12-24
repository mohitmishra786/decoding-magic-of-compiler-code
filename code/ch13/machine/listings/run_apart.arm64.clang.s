// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/machine.c
run:
        sub     sp, sp, #112
        movi    v0.2d, #0000000000000000
        str     x21, [sp, #80]
        mov     w21, wzr
        stp     x20, x19, [sp, #96]
        mov     x19, x0
        mov     x20, sp
        stp     x29, x30, [sp, #64]
        add     x29, sp, #64
        str     xzr, [sp, #56]
        stur    q0, [sp, #40]
        stur    q0, [sp, #24]
        stur    q0, [sp, #8]
        str     x1, [sp]
        b       .LBB0_2
.LBB0_1:
        ldr     x9, [x20, x10, lsl #3]
        asr     x9, x9, #1
        str     x9, [x20, x8, lsl #3]
.LBB0_2:
        add     x11, x19, w21, sxtw #3
        add     w21, w21, #1
        mov     x0, #-2
        ldr     w13, [x11, #4]
        ldrb    w9, [x11]
        ldrb    w8, [x11, #1]
        ldrb    w10, [x11, #2]
        ldrb    w11, [x11, #3]
        sxtw    x12, w13
        cmp     w9, #3
        b.le    .LBB0_6
        cmp     w9, #5
        b.le    .LBB0_10
        cmp     w9, #6
        b.eq    .LBB0_16
        cmp     w9, #7
        mov     w21, w13
        b.eq    .LBB0_2
        b       .LBB0_20
.LBB0_6:
        cmp     w9, #1
        b.gt    .LBB0_13
        cbz     w9, .LBB0_17
        cmp     w9, #1
        b.ne    .LBB0_22
        ldr     x0, [x20, x10, lsl #3]
        ldr     x1, [x20, x11, lsl #3]
        add     x2, x20, x8, lsl #3
        bl      checked_add
        tbnz    w0, #0, .LBB0_2
        b       .LBB0_19
.LBB0_10:
        cmp     w9, #4
        b.eq    .LBB0_1
        cmp     w9, #5
        b.ne    .LBB0_22
        ldr     x9, [x20, x10, lsl #3]
        ldr     x10, [x20, x11, lsl #3]
        cmp     x9, x10
        cset    w9, lt
        str     x9, [x20, x8, lsl #3]
        b       .LBB0_2
.LBB0_13:
        cmp     w9, #2
        b.eq    .LBB0_18
        cmp     w9, #3
        b.ne    .LBB0_22
        ldr     x9, [x20, x10, lsl #3]
        and     x9, x9, #0x1
        str     x9, [x20, x8, lsl #3]
        b       .LBB0_2
.LBB0_16:
        ldr     x8, [x20, x8, lsl #3]
        cmp     x8, #0
        csel    w21, w21, w12, eq
        b       .LBB0_2
.LBB0_17:
        str     x12, [x20, x8, lsl #3]
        b       .LBB0_2
.LBB0_18:
        ldr     x0, [x20, x10, lsl #3]
        add     x1, x20, x8, lsl #3
        bl      checked_triple
        tbnz    w0, #0, .LBB0_2
.LBB0_19:
        mov     x0, #-1
        b       .LBB0_22
.LBB0_20:
        cmp     w9, #8
        b.ne    .LBB0_22
        mov     x9, sp
        ldr     x0, [x9, x8, lsl #3]
.LBB0_22:
        ldp     x20, x19, [sp, #96]
        ldr     x21, [sp, #80]
        ldp     x29, x30, [sp, #64]
        add     sp, sp, #112
        ret
