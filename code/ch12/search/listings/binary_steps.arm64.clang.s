// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/search.c
binary_steps:
        cmp     w1, #1
        b.lt    .LBB3_3
        mov     x8, x0
        b.ne    .LBB3_4
.LBB3_2:
        sub     x9, x8, x0
        ldr     w8, [x8]
        lsr     x9, x9, #2
        cmp     w8, w2
        cinc    w0, w9, lt
        ret
.LBB3_3:
        mov     w0, wzr
        ret
.LBB3_4:
        mov     x8, x0
        b       .LBB3_6
.LBB3_5:
        sub     w1, w1, w9
        add     x8, x8, w10, uxtw #2
        cmp     w1, #1
        b.le    .LBB3_2
.LBB3_6:
        lsr     w9, w1, #1
        add     x10, x8, w9, uxtw #2
        ldur    w10, [x10, #-4]
        cmp     w10, w2
        mov     w10, w9
        b.lt    .LBB3_5
        mov     w10, wzr
        b       .LBB3_5
