// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/search.c
linear_exit:
        mov     x8, x0
        cmp     w1, #0
        mov     w0, w1
        b.le    .LBB0_4
        mov     x9, xzr
.LBB0_2:
        ldr     w10, [x8, x9, lsl #2]
        cmp     w10, w2
        b.ge    .LBB0_5
        add     x9, x9, #1
        cmp     x0, x9
        b.ne    .LBB0_2
.LBB0_4:
        ret
.LBB0_5:
        mov     w0, w9
        ret
