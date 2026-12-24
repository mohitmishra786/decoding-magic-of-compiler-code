// Clang 23.1.8, arm64-sve2
// clang -std=c17 -O3 -march=armv9-a -S c/add.c
add_apart:
        cmp     w3, #1
        b.lt    .LBB1_8
        mov     w8, w3
        cnth    x9
        cmp     x9, x8
        b.ls    .LBB1_3
        mov     x9, xzr
        b       .LBB1_6
.LBB1_3:
        neg     x9, x9
        mov     x10, x1
        mov     x11, x2
        and     x9, x9, x8
        mov     x12, x0
        mov     x13, x9
.LBB1_4:
        ldr     z0, [x10]
        ldr     z1, [x11]
        dech    x13
        ldr     z2, [x10, #1, mul vl]
        ldr     z3, [x11, #1, mul vl]
        incb    x11, all, mul #2
        incb    x10, all, mul #2
        fadd    z0.s, z0.s, z1.s
        fadd    z1.s, z2.s, z3.s
        str     z0, [x12]
        str     z1, [x12, #1, mul vl]
        incb    x12, all, mul #2
        cbnz    x13, .LBB1_4
        cmp     x9, x8
        b.eq    .LBB1_8
.LBB1_6:
        lsl     x12, x9, #2
        sub     x8, x8, x9
        add     x10, x0, x12
        add     x11, x2, x12
        add     x12, x1, x12
.LBB1_7:
        ldr     s0, [x12], #4
        subs    x8, x8, #1
        ldr     s1, [x11], #4
        fadd    s0, s0, s1
        str     s0, [x10], #4
        b.ne    .LBB1_7
.LBB1_8:
        ret
