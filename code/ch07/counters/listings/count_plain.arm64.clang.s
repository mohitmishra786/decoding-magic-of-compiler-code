// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/counters.c
count_plain:
        cmp     x1, #1
        b.lt    .LBB1_2
        ldr     x8, [x0]
        add     x8, x8, x1
        str     x8, [x0]
.LBB1_2:
        ret
