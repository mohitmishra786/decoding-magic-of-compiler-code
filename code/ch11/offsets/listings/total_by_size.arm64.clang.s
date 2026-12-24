// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/order.c
total_by_size:
        cmp     w1, #1
        b.lt    .LBB1_3
        movi    d0, #0000000000000000
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB1_4
        mov     x9, xzr
        b       .LBB1_7
.LBB1_3:
        movi    d0, #0000000000000000
        ret
.LBB1_4:
        and     x9, x8, #0x7ffffffc
        add     x10, x0, #32
        and     x11, x8, #0x7ffffffc
.LBB1_5:
        ldur    d1, [x10, #-32]
        subs    x11, x11, #4
        fadd    d0, d0, d1
        ldur    d1, [x10, #-16]
        fadd    d0, d0, d1
        ldr     d1, [x10]
        fadd    d0, d0, d1
        ldr     d1, [x10, #16]
        add     x10, x10, #64
        fadd    d0, d0, d1
        b.ne    .LBB1_5
        cmp     x9, x8
        b.eq    .LBB1_9
.LBB1_7:
        add     x10, x0, x9, lsl #4
        sub     x8, x8, x9
.LBB1_8:
        ldr     d1, [x10], #16
        subs    x8, x8, #1
        fadd    d0, d0, d1
        b.ne    .LBB1_8
.LBB1_9:
        ret
