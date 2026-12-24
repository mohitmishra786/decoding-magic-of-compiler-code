// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/search.c
binary_steps:
        cmp     w1, #1
        b.lt    .LBB3_5
        mov     x8, x0
        b.eq    .LBB3_4
        mov     x8, x0
.LBB3_3:
        lsr     w9, w1, #1
        add     x10, x8, w9, uxtw #2
        sub     w1, w1, w9
        ldur    w10, [x10, #-4]
        cmp     w10, w2
        csel    w10, w9, wzr, lt
        cmp     w1, #1
        add     x8, x8, w10, uxtw #2
        b.gt    .LBB3_3
.LBB3_4:
        sub     x9, x8, x0
        ldr     w8, [x8]
        lsr     x9, x9, #2
        cmp     w8, w2
        cinc    w0, w9, lt
        ret
.LBB3_5:
        mov     w0, wzr
        ret
