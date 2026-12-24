// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/levels.c
by_flag:
        cmp     w2, #1
        b.lt    .LBB2_16
        mov     w8, w2
        cmp     w2, #8
        cbz     w3, .LBB2_4
        b.hs    .LBB2_6
        mov     x9, xzr
        b       .LBB2_9
.LBB2_4:
        b.hs    .LBB2_11
        mov     x9, xzr
        b       .LBB2_14
.LBB2_6:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
.LBB2_7:
        ldp     q0, q3, [x10, #-16]
        subs    x12, x12, #8
        ldp     q1, q2, [x11, #-16]
        add     x11, x11, #32
        sub     v0.4s, v0.4s, v1.4s
        sub     v1.4s, v3.4s, v2.4s
        stp     q0, q1, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB2_7
        cmp     x9, x8
        b.eq    .LBB2_16
.LBB2_9:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x11
        add     x11, x1, x11
.LBB2_10:
        ldr     w9, [x11], #4
        ldr     w12, [x10]
        subs    x8, x8, #1
        sub     w9, w12, w9
        str     w9, [x10], #4
        b.ne    .LBB2_10
        b       .LBB2_16
.LBB2_11:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
.LBB2_12:
        ldp     q0, q3, [x10, #-16]
        subs    x12, x12, #8
        ldp     q1, q2, [x11, #-16]
        add     x11, x11, #32
        add     v0.4s, v0.4s, v1.4s
        add     v1.4s, v3.4s, v2.4s
        stp     q0, q1, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB2_12
        cmp     x9, x8
        b.eq    .LBB2_16
.LBB2_14:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x1, x11
        add     x11, x0, x11
.LBB2_15:
        ldr     w9, [x10], #4
        ldr     w12, [x11]
        subs    x8, x8, #1
        add     w9, w12, w9
        str     w9, [x11], #4
        b.ne    .LBB2_15
.LBB2_16:
        ret
