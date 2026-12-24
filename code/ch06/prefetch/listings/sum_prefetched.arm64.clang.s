// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/gather.c
sum_prefetched:
        cmp     w2, #1
        b.lt    .LBB1_5
        mov     w9, w2
        mov     x8, x0
        mov     w0, wzr
        add     x10, x1, #128
        neg     x11, x9
        mov     w12, #32
        b       .LBB1_3
.LBB1_2:
        ldur    w13, [x10, #-128]
        add     x12, x12, #1
        add     x10, x10, #4
        add     x14, x11, x12
        ldr     w13, [x8, x13, lsl #2]
        cmp     x14, #32
        add     w0, w13, w0
        b.eq    .LBB1_6
.LBB1_3:
        cmp     x12, x9
        b.hs    .LBB1_2
        ldr     w13, [x10]
        lsl     x13, x13, #2
        prfm    pldl1keep, [x8, x13]
        b       .LBB1_2
.LBB1_5:
        mov     w0, wzr
.LBB1_6:
        ret
