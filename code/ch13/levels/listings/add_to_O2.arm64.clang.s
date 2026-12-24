// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/levels.c
add_to:
        cmp     w2, #1
        b.lt    .LBB0_8
        cmp     w2, #8
        mov     w8, w2
        b.hs    .LBB0_3
        mov     x9, xzr
        b       .LBB0_6
.LBB0_3:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x1, #16
        and     x12, x8, #0x7ffffff8
.LBB0_4:
        ldp     q0, q3, [x10, #-16]
        subs    x12, x12, #8
        ldp     q1, q2, [x11, #-16]
        add     x11, x11, #32
        add     v0.4s, v0.4s, v1.4s
        add     v1.4s, v3.4s, v2.4s
        stp     q0, q1, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB0_4
        cmp     x9, x8
        b.eq    .LBB0_8
.LBB0_6:
        lsl     x11, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x11
        add     x11, x1, x11
.LBB0_7:
        ldr     w9, [x11], #4
        ldr     w12, [x10]
        subs    x8, x8, #1
        add     w9, w12, w9
        str     w9, [x10], #4
        b.ne    .LBB0_7
.LBB0_8:
        ret
