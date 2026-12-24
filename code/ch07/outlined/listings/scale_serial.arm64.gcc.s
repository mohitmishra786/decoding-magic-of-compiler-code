// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/scale.c
scale_serial:
        cmp     w1, 0
        ble     .L9
        add     x1, x0, w1, uxtw 2
.L11:
        ldr     s31, [x0]
        fmul    s31, s31, s0
        str     s31, [x0], 4
        cmp     x0, x1
        bne     .L11
.L9:
        ret
