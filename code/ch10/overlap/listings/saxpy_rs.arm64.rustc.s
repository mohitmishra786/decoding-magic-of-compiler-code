// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/saxpy.rs
saxpy_rs:
        cmp     x1, x3
        csel    x8, x1, x3, lo
        cbz     x8, .LBB1_8
        cmp     x8, #8
        b.hs    .LBB1_3
        mov     x9, xzr
        b       .LBB1_6
.LBB1_3:
        and     x9, x8, #0x1ffffffffffffff8
        add     x10, x2, #16
        add     x11, x0, #16
        and     x12, x8, #0x1ffffffffffffff8
.LBB1_4:
        ldp     q1, q2, [x10, #-16]
        subs    x12, x12, #8
        ldp     q3, q4, [x11, #-16]
        add     x10, x10, #32
        fmul    v1.4s, v1.4s, v0.s[0]
        fmul    v2.4s, v2.4s, v0.s[0]
        fadd    v1.4s, v3.4s, v1.4s
        fadd    v2.4s, v4.4s, v2.4s
        stp     q1, q2, [x11, #-16]
        add     x11, x11, #32
        b.ne    .LBB1_4
        cmp     x8, x9
        b.eq    .LBB1_8
.LBB1_6:
        lsl     x10, x9, #2
        sub     x8, x8, x9
        add     x9, x0, x10
        add     x10, x2, x10
.LBB1_7:
        ldr     s1, [x10], #4
        ldr     s2, [x9]
        subs    x8, x8, #1
        fmul    s1, s0, s1
        fadd    s1, s2, s1
        str     s1, [x9], #4
        b.ne    .LBB1_7
.LBB1_8:
        ret
