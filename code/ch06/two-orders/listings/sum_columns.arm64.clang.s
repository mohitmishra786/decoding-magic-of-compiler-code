// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/walk.c
sum_columns:
        mov     x9, xzr
        mov     w8, wzr
.LBB1_1:
        mov     w10, wzr
        mov     w11, #1024
        mov     x12, x0
.LBB1_2:
        ldr     w13, [x12]
        ldr     w14, [x12, #4096]
        subs    x11, x11, #2
        add     x12, x12, #2, lsl #12
        add     w8, w13, w8
        add     w10, w14, w10
        b.ne    .LBB1_2
        add     x9, x9, #1
        add     w8, w10, w8
        add     x0, x0, #4
        cmp     x9, #1024
        b.ne    .LBB1_1
        mov     w0, w8
        ret
