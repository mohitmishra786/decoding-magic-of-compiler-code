// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/saxpy.c
scatter:
        cmp     w3, #1
        b.lt    .LBB3_3
        mov     w8, w3
.LBB3_2:
        ldrsw   x9, [x2], #4
        subs    x8, x8, #1
        ldr     s0, [x1], #4
        ldr     s1, [x0, x9, lsl #2]
        fadd    s0, s0, s1
        str     s0, [x0, x9, lsl #2]
        b.ne    .LBB3_2
.LBB3_3:
        ret
