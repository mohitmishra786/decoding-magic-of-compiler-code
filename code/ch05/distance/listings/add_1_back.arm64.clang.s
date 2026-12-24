// Clang 23.1.8, arm64
// clang -std=c17 -O3 -S c/distance.c
add_1_back:
        cmp     w1, #2
        b.lt    .LBB0_3
        mov     w9, w1
        ldr     w8, [x0], #4
        sub     x9, x9, #1
.LBB0_2:
        ldr     w10, [x0]
        subs    x9, x9, #1
        add     w8, w10, w8
        str     w8, [x0], #4
        b.ne    .LBB0_2
.LBB0_3:
        ret
