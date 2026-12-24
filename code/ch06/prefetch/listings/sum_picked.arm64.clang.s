// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/gather.c
sum_picked:
        cmp     w2, #1
        b.lt    .LBB0_3
        cmp     w2, #4
        mov     w9, w2
        b.hs    .LBB0_4
        mov     x10, xzr
        mov     w8, wzr
        b       .LBB0_7
.LBB0_3:
        mov     w8, wzr
        mov     w0, w8
        ret
.LBB0_4:
        mov     w8, wzr
        mov     w11, wzr
        mov     w12, wzr
        mov     w13, wzr
        and     x10, x9, #0x7ffffffc
        add     x14, x1, #8
        and     x15, x9, #0x7ffffffc
.LBB0_5:
        ldp     w16, w17, [x14, #-8]
        ldp     w18, w2, [x14], #16
        subs    x15, x15, #4
        ldr     w16, [x0, x16, lsl #2]
        ldr     w17, [x0, x17, lsl #2]
        ldr     w18, [x0, x18, lsl #2]
        ldr     w2, [x0, x2, lsl #2]
        add     w8, w16, w8
        add     w11, w17, w11
        add     w12, w18, w12
        add     w13, w2, w13
        b.ne    .LBB0_5
        add     w8, w11, w8
        add     w11, w13, w12
        cmp     x10, x9
        add     w8, w11, w8
        b.eq    .LBB0_9
.LBB0_7:
        add     x11, x1, x10, lsl #2
        sub     x9, x9, x10
.LBB0_8:
        ldr     w10, [x11], #4
        subs    x9, x9, #1
        ldr     w10, [x0, x10, lsl #2]
        add     w8, w10, w8
        b.ne    .LBB0_8
.LBB0_9:
        mov     w0, w8
        ret
