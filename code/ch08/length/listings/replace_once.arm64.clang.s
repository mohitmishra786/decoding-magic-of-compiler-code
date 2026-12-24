// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/length.c
replace_once:
        stp     x29, x30, [sp, #-32]!
        str     x19, [sp, #16]
        mov     x29, sp
        mov     x19, x0
        bl      strlen
        cbz     x0, .LBB2_52
        cmp     x0, #4
        b.hs    .LBB2_3
        mov     x8, xzr
        b       .LBB2_53
.LBB2_3:
        cmp     x0, #16
        b.hs    .LBB2_5
        mov     x8, xzr
        b       .LBB2_41
.LBB2_5:
        and     x9, x0, #0xc
        and     x8, x0, #0xfffffffffffffff0
        add     x10, x19, #7
        mov     w11, #95
        and     x12, x0, #0xfffffffffffffff0
        b       .LBB2_7
.LBB2_6:
        subs    x12, x12, #16
        add     x10, x10, #16
        b.eq    .LBB2_39
.LBB2_7:
        ldur    q0, [x10, #-7]
        umov    w13, v0.b[0]
        cmp     w13, #32
        b.ne    .LBB2_9
        sturb   w11, [x10, #-7]
.LBB2_9:
        umov    w13, v0.b[1]
        cmp     w13, #32
        b.ne    .LBB2_11
        sturb   w11, [x10, #-6]
.LBB2_11:
        umov    w13, v0.b[2]
        cmp     w13, #32
        b.ne    .LBB2_13
        sturb   w11, [x10, #-5]
.LBB2_13:
        umov    w13, v0.b[3]
        cmp     w13, #32
        b.ne    .LBB2_15
        sturb   w11, [x10, #-4]
.LBB2_15:
        umov    w13, v0.b[4]
        cmp     w13, #32
        b.ne    .LBB2_17
        sturb   w11, [x10, #-3]
.LBB2_17:
        umov    w13, v0.b[5]
        cmp     w13, #32
        b.ne    .LBB2_19
        sturb   w11, [x10, #-2]
.LBB2_19:
        umov    w13, v0.b[6]
        cmp     w13, #32
        b.ne    .LBB2_21
        sturb   w11, [x10, #-1]
.LBB2_21:
        umov    w13, v0.b[7]
        cmp     w13, #32
        b.ne    .LBB2_23
        strb    w11, [x10]
.LBB2_23:
        umov    w13, v0.b[8]
        cmp     w13, #32
        b.ne    .LBB2_25
        strb    w11, [x10, #1]
.LBB2_25:
        umov    w13, v0.b[9]
        cmp     w13, #32
        b.ne    .LBB2_27
        strb    w11, [x10, #2]
.LBB2_27:
        umov    w13, v0.b[10]
        cmp     w13, #32
        b.ne    .LBB2_29
        strb    w11, [x10, #3]
.LBB2_29:
        umov    w13, v0.b[11]
        cmp     w13, #32
        b.ne    .LBB2_31
        strb    w11, [x10, #4]
.LBB2_31:
        umov    w13, v0.b[12]
        cmp     w13, #32
        b.ne    .LBB2_33
        strb    w11, [x10, #5]
.LBB2_33:
        umov    w13, v0.b[13]
        cmp     w13, #32
        b.ne    .LBB2_35
        strb    w11, [x10, #6]
.LBB2_35:
        umov    w13, v0.b[14]
        cmp     w13, #32
        b.ne    .LBB2_37
        strb    w11, [x10, #7]
.LBB2_37:
        umov    w13, v0.b[15]
        cmp     w13, #32
        b.ne    .LBB2_6
        strb    w11, [x10, #8]
        b       .LBB2_6
.LBB2_39:
        cmp     x0, x8
        b.eq    .LBB2_52
        cbz     x9, .LBB2_53
.LBB2_41:
        mov     x10, x8
        and     x8, x0, #0xfffffffffffffffc
        mov     w11, #95
        add     x9, x10, x19
        sub     x10, x10, x8
        add     x9, x9, #1
        b       .LBB2_43
.LBB2_42:
        adds    x10, x10, #4
        add     x9, x9, #4
        b.eq    .LBB2_51
.LBB2_43:
        ldur    s0, [x9, #-1]
        ushll   v0.8h, v0.8b, #0
        umov    w12, v0.h[0]
        cmp     w12, #32
        b.ne    .LBB2_45
        sturb   w11, [x9, #-1]
.LBB2_45:
        umov    w12, v0.h[1]
        cmp     w12, #32
        b.ne    .LBB2_47
        strb    w11, [x9]
.LBB2_47:
        umov    w12, v0.h[2]
        cmp     w12, #32
        b.ne    .LBB2_49
        strb    w11, [x9, #1]
.LBB2_49:
        umov    w12, v0.h[3]
        cmp     w12, #32
        b.ne    .LBB2_42
        strb    w11, [x9, #2]
        b       .LBB2_42
.LBB2_51:
        cmp     x0, x8
        b.ne    .LBB2_53
.LBB2_52:
        ldr     x19, [sp, #16]
        ldp     x29, x30, [sp], #32
        ret
.LBB2_53:
        sub     x9, x0, x8
        add     x8, x19, x8
        mov     w10, #95
        b       .LBB2_55
.LBB2_54:
        subs    x9, x9, #1
        add     x8, x8, #1
        b.eq    .LBB2_52
.LBB2_55:
        ldrb    w11, [x8]
        cmp     w11, #32
        b.ne    .LBB2_54
        strb    w10, [x8]
        b       .LBB2_54
