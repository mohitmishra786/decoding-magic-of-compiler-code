// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counter.c
sum_into_int:
        cmp     w2, 0
        ble     .L1
        ldr     w3, [x0]
        add     x2, x1, w2, uxtw 2
.L3:
        ldr     w4, [x1], 4
        cmp     w4, 0
        cinc    w3, w3, gt
        str     w3, [x0]
        cmp     x2, x1
        bne     .L3
.L1:
        ret
