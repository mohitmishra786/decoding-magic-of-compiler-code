// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/distance.c
add_8_back:
        cmp     w1, #9
        b.lt    .LBB1_8
        mov     w8, w1
        sub     x10, x8, #8
        cmp     x10, #4
        b.hs    .LBB1_3
        mov     w9, #8
        b       .LBB1_6
.LBB1_3:
        and     x11, x10, #0xfffffffffffffffc
        add     x12, x0, #32
        and     x13, x10, #0xfffffffffffffffc
        add     x9, x11, #8
.LBB1_4:
        ldur    q0, [x12, #-32]
        ldr     q1, [x12]
        subs    x13, x13, #4
        add     v0.4s, v1.4s, v0.4s
        str     q0, [x12], #16
        b.ne    .LBB1_4
        cmp     x10, x11
        b.eq    .LBB1_8
.LBB1_6:
        add     x10, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB1_7:
        ldur    w9, [x10, #-32]
        ldr     w11, [x10]
        subs    x8, x8, #1
        add     w9, w11, w9
        str     w9, [x10], #4
        b.ne    .LBB1_7
.LBB1_8:
        ret
