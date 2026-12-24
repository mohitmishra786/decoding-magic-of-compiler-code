// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/idioms.c
ones:
        cbz     x1, .LBB2_8
        cmp     x1, #8
        b.hs    .LBB2_3
        mov     x8, xzr
        b       .LBB2_6
.LBB2_3:
        movi    v0.4s, #1
        and     x8, x1, #0xfffffffffffffff8
        add     x9, x0, #16
        and     x10, x1, #0xfffffffffffffff8
.LBB2_4:
        subs    x10, x10, #8
        stp     q0, q0, [x9, #-16]
        add     x9, x9, #32
        b.ne    .LBB2_4
        cmp     x1, x8
        b.eq    .LBB2_8
.LBB2_6:
        add     x9, x0, x8, lsl #2
        sub     x8, x1, x8
        mov     w10, #1
.LBB2_7:
        subs    x8, x8, #1
        str     w10, [x9], #4
        b.ne    .LBB2_7
.LBB2_8:
        ret
