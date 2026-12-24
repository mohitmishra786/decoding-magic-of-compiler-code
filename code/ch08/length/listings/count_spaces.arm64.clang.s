// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/length.c
count_spaces:
        stp     x29, x30, [sp, #-32]!
        str     x19, [sp, #16]
        mov     x29, sp
        mov     x19, x0
        bl      strlen
        cbz     x0, .LBB0_3
        cmp     x0, #4
        b.hs    .LBB0_4
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB0_13
.LBB0_3:
        mov     w8, wzr
        b       .LBB0_15
.LBB0_4:
        cmp     x0, #32
        b.hs    .LBB0_6
        mov     x9, xzr
        mov     w8, wzr
        b       .LBB0_10
.LBB0_6:
        movi    v0.2d, #0000000000000000
        movi    v1.16b, #32
        and     x10, x0, #0x1c
        movi    v3.4s, #1
        movi    v2.2d, #0000000000000000
        and     x9, x0, #0xffffffffffffffe0
        movi    v5.2d, #0000000000000000
        movi    v4.2d, #0000000000000000
        add     x8, x19, #16
        movi    v6.2d, #0000000000000000
        movi    v7.2d, #0000000000000000
        and     x11, x0, #0xffffffffffffffe0
        movi    v16.2d, #0000000000000000
        movi    v17.2d, #0000000000000000
.LBB0_7:
        ldp     q18, q19, [x8, #-16]
        subs    x11, x11, #32
        add     x8, x8, #32
        cmeq    v18.16b, v18.16b, v1.16b
        cmeq    v19.16b, v19.16b, v1.16b
        ushll2  v20.8h, v18.16b, #0
        ushll   v18.8h, v18.8b, #0
        ushll2  v21.8h, v19.16b, #0
        ushll   v19.8h, v19.8b, #0
        ushll   v22.4s, v20.4h, #0
        ushll2  v20.4s, v20.8h, #0
        ushll   v23.4s, v18.4h, #0
        ushll2  v18.4s, v18.8h, #0
        ushll2  v24.4s, v21.8h, #0
        ushll   v25.4s, v19.4h, #0
        ushll2  v19.4s, v19.8h, #0
        ushll   v21.4s, v21.4h, #0
        and     v22.16b, v22.16b, v3.16b
        and     v20.16b, v20.16b, v3.16b
        and     v23.16b, v23.16b, v3.16b
        and     v18.16b, v18.16b, v3.16b
        and     v24.16b, v24.16b, v3.16b
        and     v25.16b, v25.16b, v3.16b
        and     v19.16b, v19.16b, v3.16b
        and     v21.16b, v21.16b, v3.16b
        add     v6.4s, v6.4s, v20.4s
        add     v4.4s, v4.4s, v22.4s
        add     v2.4s, v2.4s, v23.4s
        add     v5.4s, v5.4s, v18.4s
        add     v17.4s, v17.4s, v24.4s
        add     v7.4s, v7.4s, v25.4s
        add     v16.4s, v16.4s, v21.4s
        add     v0.4s, v0.4s, v19.4s
        b.ne    .LBB0_7
        add     v0.4s, v0.4s, v5.4s
        add     v1.4s, v17.4s, v6.4s
        cmp     x0, x9
        add     v2.4s, v7.4s, v2.4s
        add     v3.4s, v16.4s, v4.4s
        add     v0.4s, v0.4s, v1.4s
        add     v2.4s, v2.4s, v3.4s
        add     v0.4s, v2.4s, v0.4s
        addv    s0, v0.4s
        fmov    w8, s0
        b.eq    .LBB0_15
        cbz     x10, .LBB0_13
.LBB0_10:
        movi    v0.2d, #0000000000000000
        movi    v1.4h, #32
        mov     x10, x9
        movi    v2.4s, #1
        and     x9, x0, #0xfffffffffffffffc
        mov     v0.s[0], w8
        sub     x8, x10, x9
        add     x10, x19, x10
.LBB0_11:
        ldr     s3, [x10], #4
        adds    x8, x8, #4
        ushll   v3.8h, v3.8b, #0
        cmeq    v3.4h, v3.4h, v1.4h
        ushll   v3.4s, v3.4h, #0
        and     v3.16b, v3.16b, v2.16b
        add     v0.4s, v0.4s, v3.4s
        b.ne    .LBB0_11
        addv    s0, v0.4s
        cmp     x0, x9
        fmov    w8, s0
        b.eq    .LBB0_15
.LBB0_13:
        sub     x10, x0, x9
        add     x9, x19, x9
.LBB0_14:
        ldrb    w11, [x9], #1
        cmp     w11, #32
        cinc    w8, w8, eq
        subs    x10, x10, #1
        b.ne    .LBB0_14
.LBB0_15:
        ldr     x19, [sp, #16]
        mov     w0, w8
        ldp     x29, x30, [sp], #32
        ret
