// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/add.c
add_arrays:
        cmp     w3, #1
        b.lt    .LBB0_6
        cmp     w3, #8
        mov     w8, w3
        b.lo    .LBB0_3
        sub     x9, x2, x0
        sub     x10, x1, x0
        cmn     x9, #32
        mov     x9, #-32
        ccmp    x10, x9, #2, ls
        b.ls    .LBB0_7
.LBB0_3:
        mov     x9, xzr
.LBB0_4:
        lsl     x12, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x12
        add     x11, x2, x12
        add     x12, x1, x12
.LBB0_5:
        ldr     s0, [x12], #4
        subs    x8, x8, #1
        ldr     s1, [x11], #4
        fadd    s0, s0, s1
        str     s0, [x10], #4
        b.ne    .LBB0_5
.LBB0_6:
        ret
.LBB0_7:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x2, #16
        add     x12, x1, #16
        and     x13, x8, #0x7ffffff8
.LBB0_8:
        ldp     q0, q3, [x11, #-16]
        subs    x13, x13, #8
        ldp     q1, q2, [x12, #-16]
        add     x11, x11, #32
        add     x12, x12, #32
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v1.4s, v2.4s, v3.4s
        stp     q0, q1, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB0_8
        cmp     x9, x8
        b.eq    .LBB0_6
        b       .LBB0_4
