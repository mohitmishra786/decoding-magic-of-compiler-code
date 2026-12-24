// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/particles.c
move_structs:
        cmp     w1, #1
        b.lt    .LBB0_8
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB0_3
        mov     x9, xzr
        b       .LBB0_6
.LBB0_3:
        and     x9, x8, #0x7ffffffc
        add     x10, x0, #64
        and     x11, x8, #0x7ffffffc
.LBB0_4:
        ldur    s1, [x10, #-52]
        ldur    s2, [x10, #-64]
        subs    x11, x11, #4
        ldur    s3, [x10, #-20]
        ldur    s4, [x10, #-32]
        ldr     s5, [x10, #12]
        ldr     s6, [x10]
        fmadd   s1, s1, s0, s2
        ldr     s2, [x10, #44]
        ldr     s7, [x10, #32]
        fmadd   s3, s3, s0, s4
        fmadd   s4, s5, s0, s6
        fmadd   s2, s2, s0, s7
        stur    s1, [x10, #-64]
        stur    s3, [x10, #-32]
        str     s4, [x10]
        str     s2, [x10, #32]
        add     x10, x10, #128
        b.ne    .LBB0_4
        cmp     x9, x8
        b.eq    .LBB0_8
.LBB0_6:
        add     x10, x0, x9, lsl #5
        sub     x8, x8, x9
.LBB0_7:
        ldr     s1, [x10, #12]
        ldr     s2, [x10]
        subs    x8, x8, #1
        fmadd   s1, s1, s0, s2
        str     s1, [x10], #32
        b.ne    .LBB0_7
.LBB0_8:
        ret
