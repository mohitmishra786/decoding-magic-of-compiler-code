// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/work.c
sum_volatile:
        sub     sp, sp, #16
        cmp     w1, #1
        str     wzr, [sp, #12]
        b.lt    .LBB3_3
        mov     w8, w1
.LBB3_2:
        ldr     w9, [x0], #4
        ldr     w10, [sp, #12]
        subs    x8, x8, #1
        add     w9, w10, w9
        str     w9, [sp, #12]
        b.ne    .LBB3_2
.LBB3_3:
        add     sp, sp, #16
        ret
