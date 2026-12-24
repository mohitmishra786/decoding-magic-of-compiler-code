// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/walk.c
sum_columns_f:
        movi    v0.2s, #0
        add     x1, x0, 4194304
        add     x2, x0, 4198400
.L13:
        sub     x0, x1, #4194304
.L14:
        ldr     s31, [x0]
        add     x0, x0, 4096
        fadd    s0, s0, s31
        cmp     x0, x1
        bne     .L14
        add     x1, x0, 4
        cmp     x1, x2
        bne     .L13
        ret
