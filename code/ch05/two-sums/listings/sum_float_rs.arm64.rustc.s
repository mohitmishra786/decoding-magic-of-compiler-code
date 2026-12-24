// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/sum.rs
sum_float_rs:
        movi    d0, #0000000000000000
        cbz     x1, .LBB0_8
        cmp     x1, #8
        b.hs    .LBB0_3
        mov     x8, xzr
        b       .LBB0_6
.LBB0_3:
        and     x8, x1, #0xfffffffffffffff8
        add     x9, x0, #16
        and     x10, x1, #0xfffffffffffffff8
.LBB0_4:
        ldp     q1, q2, [x9, #-16]
        subs    x10, x10, #8
        add     x9, x9, #32
        mov     s3, v1.s[1]
        fadd    s0, s0, s1
        mov     s4, v1.s[2]
        mov     s1, v1.s[3]
        fadd    s0, s0, s3
        mov     s3, v2.s[2]
        fadd    s0, s0, s4
        fadd    s0, s0, s1
        mov     s1, v2.s[1]
        fadd    s0, s0, s2
        fadd    s0, s0, s1
        mov     s1, v2.s[3]
        fadd    s0, s0, s3
        fadd    s0, s0, s1
        b.ne    .LBB0_4
        cmp     x1, x8
        b.eq    .LBB0_8
.LBB0_6:
        add     x9, x0, x8, lsl #2
        sub     x8, x1, x8
.LBB0_7:
        ldr     s1, [x9], #4
        subs    x8, x8, #1
        fadd    s0, s0, s1
        b.ne    .LBB0_7
.LBB0_8:
        ret
