// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/total.c
total_digits:
        cmp     x0, x1
        b.hs    .LBB2_11
        mov     x8, xzr
        mov     w9, #10
.LBB2_2:
        ldrb    w10, [x0], #1
        cmp     w10, #44
        b.ne    .LBB2_2
.LBB2_3:
        ldrb    w10, [x0], #1
        cmp     w10, #44
        b.ne    .LBB2_3
        ldrb    w11, [x0]
        sub     w10, w11, #48
        cmp     w10, #9
        b.hi    .LBB2_7
        mov     x10, xzr
.LBB2_6:
        and     w12, w11, #0xf
        madd    x10, x10, x9, x12
        ldrb    w11, [x0, #1]!
        sub     w12, w11, #48
        cmp     w12, #10
        b.lo    .LBB2_6
        b       .LBB2_8
.LBB2_7:
        mov     x10, xzr
.LBB2_8:
        ldrb    w11, [x0], #1
        cmp     w11, #10
        b.ne    .LBB2_8
        cmp     x0, x1
        add     x8, x10, x8
        b.lo    .LBB2_2
        mov     x0, x8
        ret
.LBB2_11:
        mov     x8, xzr
        mov     x0, x8
        ret
