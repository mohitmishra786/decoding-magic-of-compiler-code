// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/sum.c
sum_float:
        movi    v0.2s, #0
        cmp     w1, 0
        ble     .L9
        add     x1, x0, w1, uxtw 2
.L11:
        ldr     s31, [x0], 4
        fadd    s0, s0, s31
        cmp     x1, x0
        bne     .L11
.L9:
        ret
