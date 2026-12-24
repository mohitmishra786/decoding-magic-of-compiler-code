// Clang 23.1.8, arm64
// clang -std=c17 -O1 -S c/levels.c
add_to:
        cmp     w2, #1
        b.lt    .LBB0_3
        mov     w8, w2
.LBB0_2:
        ldr     w9, [x1], #4
        ldr     w10, [x0]
        subs    x8, x8, #1
        add     w9, w10, w9
        str     w9, [x0], #4
        b.ne    .LBB0_2
.LBB0_3:
        ret
