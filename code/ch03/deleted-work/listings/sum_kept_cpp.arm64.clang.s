// Clang 23.1.8, arm64
// clang++ -std=c++20 -O2 -S cpp/work.cc
sum_kept_cpp:
        sub     sp, sp, #16
        cmp     w1, #1
        b.lt    .LBB0_3
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB0_4
        mov     x9, xzr
        mov     w10, wzr
        b       .LBB0_13
.LBB0_3:
        mov     w10, wzr
        b       .LBB0_15
.LBB0_4:
        cmp     w1, #16
        b.hs    .LBB0_6
        mov     x9, xzr
        mov     w10, wzr
        b       .LBB0_10
.LBB0_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x8, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x9, x8, #0x7ffffff0
        add     x10, x0, #32
        and     x12, x8, #0x7ffffff0
.LBB0_7:
        ldp     q4, q5, [x10, #-32]
        subs    x12, x12, #16
        ldp     q6, q7, [x10], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x9, x8
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w10, s0
        b.eq    .LBB0_15
        cbz     x11, .LBB0_13
.LBB0_10:
        movi    v0.2d, #0000000000000000
        mov     x11, x9
        and     x9, x8, #0x7ffffffc
        mov     v0.s[0], w10
        add     x10, x0, x11, lsl #2
        sub     x11, x11, x9
.LBB0_11:
        ldr     q1, [x10], #16
        adds    x11, x11, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB0_11
        addv    s0, v0.4s
        cmp     x9, x8
        fmov    w10, s0
        b.eq    .LBB0_15
.LBB0_13:
        add     x11, x0, x9, lsl #2
        sub     x8, x8, x9
.LBB0_14:
        ldr     w9, [x11], #4
        subs    x8, x8, #1
        add     w10, w9, w10
        b.ne    .LBB0_14
.LBB0_15:
        str     w10, [sp, #12]
        add     x8, sp, #12
        add     sp, sp, #16
        ret
