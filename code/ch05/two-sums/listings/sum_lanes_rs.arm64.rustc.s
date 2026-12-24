// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/sum.rs
sum_lanes_rs:
        lsl     x8, x1, #2
        ands    x9, x8, #0x7fffffffffffffe0
        b.eq    .LBB2_5
        movi    v1.2d, #0000000000000000
        movi    v0.2d, #0000000000000000
        mov     x10, x0
.LBB2_2:
        ldp     q2, q3, [x10], #32
        subs    x9, x9, #32
        fadd    v0.4s, v3.4s, v0.4s
        fadd    v1.4s, v2.4s, v1.4s
        b.ne    .LBB2_2
        mov     s2, v1.s[2]
        faddp   s3, v1.2s
        mov     s1, v1.s[3]
        fadd    s2, s3, s2
        fadd    s1, s2, s1
        mov     s2, v0.s[1]
        fadd    s1, s1, s0
        fadd    s1, s1, s2
        mov     s2, v0.s[2]
        mov     s0, v0.s[3]
        fadd    s1, s1, s2
        fadd    s0, s1, s0
        ands    x10, x8, #0x1c
        b.ne    .LBB2_6
.LBB2_4:
        ret
.LBB2_5:
        movi    d0, #0000000000000000
        ands    x10, x8, #0x1c
        b.eq    .LBB2_4
.LBB2_6:
        movi    v1.2s, #128, lsl #24
        lsr     x9, x10, #2
        cmp     x10, #16
        b.hs    .LBB2_8
        mov     x10, xzr
        b       .LBB2_11
.LBB2_8:
        and     x10, x1, #0x1ffffffffffffff8
        and     x12, x9, #0x4
        add     x11, x0, x10, lsl #2
        and     x10, x9, #0x4
.LBB2_9:
        ldr     q2, [x11], #16
        subs    x12, x12, #4
        mov     s3, v2.s[1]
        fadd    s1, s1, s2
        mov     s4, v2.s[2]
        mov     s2, v2.s[3]
        fadd    s1, s1, s3
        fadd    s1, s1, s4
        fadd    s1, s1, s2
        b.ne    .LBB2_9
        cmp     x9, x10
        b.eq    .LBB2_13
.LBB2_11:
        and     x8, x8, #0x7fffffffffffffe0
        orr     x11, x8, x10, lsl #2
        sub     x8, x9, x10
        add     x9, x0, x11
.LBB2_12:
        ldr     s2, [x9], #4
        subs    x8, x8, #1
        fadd    s1, s1, s2
        b.ne    .LBB2_12
.LBB2_13:
        fadd    s0, s0, s1
        ret
