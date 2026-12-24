// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/largest.c
largest:
        ldr     s0, [x0]
        cmp     x1, #2
        b.lo    .LBB0_3
        sub     x8, x1, #1
        add     x9, x0, #4
.LBB0_2:
        ldr     s1, [x9], #4
        fcmp    s1, s0
        fcsel   s0, s1, s0, gt
        subs    x8, x8, #1
        b.ne    .LBB0_2
.LBB0_3:
        ret
