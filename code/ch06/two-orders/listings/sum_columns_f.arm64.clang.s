// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/walk.c
sum_columns_f:
        movi    d0, #0000000000000000
        mov     x8, xzr
.LBB2_1:
        mov     x9, xzr
.LBB2_2:
        ldr     s1, [x0, x9]
        add     x9, x9, #1, lsl #12
        cmp     x9, #1024, lsl #12
        fadd    s0, s0, s1
        b.ne    .LBB2_2
        add     x8, x8, #1
        add     x0, x0, #4
        cmp     x8, #1024
        b.ne    .LBB2_1
        ret
