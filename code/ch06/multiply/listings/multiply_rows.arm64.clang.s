// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/multiply.c
multiply_rows:
        stp     x29, x30, [sp, #-64]!
        stp     x24, x23, [sp, #16]
        add     x23, x0, #16
        mov     x29, sp
        stp     x22, x21, [sp, #32]
        mov     x21, xzr
        add     x22, x2, #16
        stp     x20, x19, [sp, #48]
        mov     x19, x1
        mov     x20, x0
.LBB1_1:
        lsl     x24, x21, #11
        mov     w1, wzr
        mov     w2, #2048
        add     x0, x20, x24
        bl      memset
        mov     x8, xzr
        add     x9, x19, x24
        mov     x10, x22
.LBB1_2:
        ldr     s0, [x9, x8, lsl #2]
        mov     x11, x23
        mov     x12, x10
        mov     w13, #512
.LBB1_3:
        ldp     q1, q4, [x11, #-16]
        subs    x13, x13, #8
        ldp     q2, q3, [x12, #-16]
        add     x12, x12, #32
        fmla    v1.4s, v2.4s, v0.s[0]
        fmla    v4.4s, v3.4s, v0.s[0]
        stp     q1, q4, [x11, #-16]
        add     x11, x11, #32
        b.ne    .LBB1_3
        add     x8, x8, #1
        add     x10, x10, #2048
        cmp     x8, #512
        b.ne    .LBB1_2
        add     x21, x21, #1
        add     x23, x23, #2048
        cmp     x21, #512
        b.ne    .LBB1_1
        ldp     x20, x19, [sp, #48]
        ldp     x22, x21, [sp, #32]
        ldp     x24, x23, [sp, #16]
        ldp     x29, x30, [sp], #64
        ret
