// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counter.c
sum_into_float:
        cmp     w2, 0
        ble     .L6
        movi    v30.2s, #0
        ldr     s31, [x0]
        add     x2, x1, w2, uxtw 2
        fmov    s29, 1.0e+0
.L9:
        ldr     w3, [x1], 4
        cmp     w3, 0
        fcsel   s28, s30, s29, le
        fadd    s31, s31, s28
        cmp     x2, x1
        bne     .L9
        str     s31, [x0]
.L6:
        ret
