// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/keep.c
keep_if:
        mov     x8, xzr
        cbnz    x2, .LBB0_3
.LBB0_1:
        mov     x0, x8
        ret
.LBB0_2:
        subs    x2, x2, #1
        b.eq    .LBB0_1
.LBB0_3:
        ldr     w9, [x1], #4
        cmp     w9, #1
        b.lt    .LBB0_2
        add     x10, x8, #1
        str     w9, [x0, x8, lsl #2]
        mov     x8, x10
        b       .LBB0_2
