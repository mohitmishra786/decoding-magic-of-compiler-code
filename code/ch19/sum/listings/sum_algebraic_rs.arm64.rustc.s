// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/sum.rs
sum_algebraic_rs:
        cbz     x1, .LBB0_4
        lsl     x8, x1, #2
        movi    d0, #0000000000000000
        mov     x10, x0
        sub     x9, x8, #4
        cmp     x9, #12
        b.lo    .LBB0_12
        lsr     x10, x9, #2
        cmp     x9, #60
        add     x9, x10, #1
        b.hs    .LBB0_5
        movi    d0, #0000000000000000
        mov     x11, xzr
        b       .LBB0_9
.LBB0_4:
        movi    d0, #0000000000000000
        ret
.LBB0_5:
        movi    v0.2d, #0000000000000000
        movi    v1.2d, #0000000000000000
        and     x11, x9, #0x7ffffffffffffff0
        movi    v2.2d, #0000000000000000
        movi    v3.2d, #0000000000000000
        add     x10, x0, x11, lsl #2
        and     x12, x9, #0xc
        add     x13, x0, #32
        and     x14, x9, #0x7ffffffffffffff0
.LBB0_6:
        ldp     q4, q5, [x13, #-32]
        subs    x14, x14, #16
        ldp     q6, q7, [x13], #64
        fadd    v0.4s, v4.4s, v0.4s
        fadd    v1.4s, v5.4s, v1.4s
        fadd    v2.4s, v6.4s, v2.4s
        fadd    v3.4s, v7.4s, v3.4s
        b.ne    .LBB0_6
        fadd    v0.4s, v1.4s, v0.4s
        cmp     x9, x11
        fadd    v0.4s, v2.4s, v0.4s
        fadd    v0.4s, v3.4s, v0.4s
        faddp   v0.4s, v0.4s, v0.4s
        faddp   s0, v0.2s
        b.eq    .LBB0_14
        cbz     x12, .LBB0_12
.LBB0_9:
        movi    v1.2d, #0000000000000000
        and     x12, x9, #0x7ffffffffffffffc
        add     x13, x0, x11, lsl #2
        add     x10, x0, x12, lsl #2
        sub     x11, x11, x12
        mov     v1.s[0], v0.s[0]
.LBB0_10:
        ldr     q0, [x13], #16
        adds    x11, x11, #4
        fadd    v1.4s, v0.4s, v1.4s
        b.ne    .LBB0_10
        faddp   v0.4s, v1.4s, v1.4s
        cmp     x9, x12
        faddp   s0, v0.2s
        b.eq    .LBB0_14
.LBB0_12:
        add     x8, x0, x8
.LBB0_13:
        ldr     s1, [x10], #4
        cmp     x10, x8
        fadd    s0, s1, s0
        b.ne    .LBB0_13
.LBB0_14:
        ret
