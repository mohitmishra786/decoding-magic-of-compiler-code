// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/order.c
total_by_topic:
        cmp     w1, #1
        b.lt    .LBB0_3
        movi    d0, #0000000000000000
        cmp     w1, #4
        mov     w8, w1
        b.hs    .LBB0_4
        mov     x9, xzr
        b       .LBB0_7
.LBB0_3:
        movi    d0, #0000000000000000
        ret
.LBB0_4:
        and     x9, x8, #0x7ffffffc
        add     x10, x0, #56
        and     x11, x8, #0x7ffffffc
.LBB0_5:
        ldur    d1, [x10, #-48]
        subs    x11, x11, #4
        fadd    d0, d0, d1
        ldur    d1, [x10, #-24]
        fadd    d0, d0, d1
        ldr     d1, [x10]
        fadd    d0, d0, d1
        ldr     d1, [x10, #24]
        add     x10, x10, #96
        fadd    d0, d0, d1
        b.ne    .LBB0_5
        cmp     x9, x8
        b.eq    .LBB0_9
.LBB0_7:
        mov     w10, #24
        sub     x8, x8, x9
        umaddl  x10, w9, w10, x0
        add     x10, x10, #8
.LBB0_8:
        ldr     d1, [x10], #24
        subs    x8, x8, #1
        fadd    d0, d0, d1
        b.ne    .LBB0_8
.LBB0_9:
        ret
