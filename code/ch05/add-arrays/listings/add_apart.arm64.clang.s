// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/add.c
add_apart:
        cmp     w3, #1
        b.lt    .LBB1_8
        cmp     w3, #8
        mov     w8, w3
        b.hs    .LBB1_3
        mov     x9, xzr
        b       .LBB1_6
.LBB1_3:
        and     x9, x8, #0x7ffffff8
        add     x10, x0, #16
        add     x11, x2, #16
        add     x12, x1, #16
        and     x13, x8, #0x7ffffff8
.LBB1_4:
        ldp     q0, q3, [x11, #-16]
        subs    x13, x13, #8
        ldp     q1, q2, [x12, #-16]
        add     x11, x11, #32
        add     x12, x12, #32
        fadd    v0.4s, v1.4s, v0.4s
        fadd    v1.4s, v2.4s, v3.4s
        stp     q0, q1, [x10, #-16]
        add     x10, x10, #32
        b.ne    .LBB1_4
        cmp     x9, x8
        b.eq    .LBB1_8
.LBB1_6:
        lsl     x12, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x12
        add     x11, x2, x12
        add     x12, x1, x12
.LBB1_7:
        ldr     s0, [x12], #4
        subs    x8, x8, #1
        ldr     s1, [x11], #4
        fadd    s0, s0, s1
        str     s0, [x10], #4
        b.ne    .LBB1_7
.LBB1_8:
        ret
