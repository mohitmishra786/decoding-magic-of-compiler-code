// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/walk.c
sum_rows:
        mov     x8, x0
        mov     x9, xzr
        mov     w0, wzr
        add     x8, x8, #32
.LBB0_1:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        mov     x10, x8
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        mov     w11, #1024
        mov     v0.s[0], w0
.LBB0_2:
        ldp     q4, q5, [x10, #-32]
        subs    x11, x11, #16
        ldp     q6, q7, [x10], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_2
        add     v0.4s, v1.4s, v0.4s
        add     x9, x9, #1
        add     x8, x8, #1, lsl #12
        cmp     x9, #1024
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w0, s0
        b.ne    .LBB0_1
        ret
