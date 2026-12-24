// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/keep.c
keep_always:
        mov     x8, xzr
        cbz     x2, .LBB1_2
.LBB1_1:
        ldr     w9, [x1], #4
        str     w9, [x0, x8, lsl #2]
        cmp     w9, #0
        cinc    x8, x8, gt
        subs    x2, x2, #1
        b.ne    .LBB1_1
.LBB1_2:
        mov     x0, x8
        ret
