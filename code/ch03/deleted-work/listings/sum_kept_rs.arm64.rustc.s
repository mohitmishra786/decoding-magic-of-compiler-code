// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/work.rs
sum_kept_rs:
        sub     sp, sp, #16
        cbz     x1, .LBB0_3
        cmp     x1, #4
        b.hs    .LBB0_4
        mov     x8, xzr
        mov     w9, wzr
        b       .LBB0_13
.LBB0_3:
        str     wzr, [sp, #12]
        add     x8, sp, #12
        add     sp, sp, #16
        ret
.LBB0_4:
        cmp     x1, #16
        b.hs    .LBB0_6
        mov     x8, xzr
        mov     w9, wzr
        b       .LBB0_10
.LBB0_6:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x10, x1, #0xc
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        and     x8, x1, #0xfffffffffffffff0
        add     x9, x0, #32
        and     x11, x1, #0xfffffffffffffff0
.LBB0_7:
        ldp     q4, q5, [x9, #-32]
        subs    x11, x11, #16
        ldp     q6, q7, [x9], #64
        add     v0.4s, v4.4s, v0.4s
        add     v1.4s, v5.4s, v1.4s
        add     v2.4s, v6.4s, v2.4s
        add     v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_7
        add     v0.4s, v1.4s, v0.4s
        cmp     x1, x8
        add     v0.4s, v2.4s, v0.4s
        add     v0.4s, v3.4s, v0.4s
        addv    s0, v0.4s
        fmov    w9, s0
        b.eq    .LBB0_15
        cbz     x10, .LBB0_13
.LBB0_10:
        movi    v0.2d, #0000000000000000
        mov     x10, x8
        and     x8, x1, #0xfffffffffffffffc
        mov     v0.s[0], w9
        add     x9, x0, x10, lsl #2
        sub     x10, x10, x8
.LBB0_11:
        ldr     q1, [x9], #16
        adds    x10, x10, #4
        add     v0.4s, v1.4s, v0.4s
        b.ne    .LBB0_11
        addv    s0, v0.4s
        cmp     x1, x8
        fmov    w9, s0
        b.eq    .LBB0_15
.LBB0_13:
        add     x10, x0, x8, lsl #2
        sub     x8, x1, x8
.LBB0_14:
        ldr     w11, [x10], #4
        subs    x8, x8, #1
        add     w9, w11, w9
        b.ne    .LBB0_14
.LBB0_15:
        str     w9, [sp, #12]
        add     x8, sp, #12
        add     sp, sp, #16
        ret
