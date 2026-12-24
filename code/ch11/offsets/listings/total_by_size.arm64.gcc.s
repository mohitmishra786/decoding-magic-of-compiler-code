// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/order.c
total_by_size:
        cmp     w1, 0
        ble     .L10
        movi    d0, #0
        add     x1, x0, w1, uxtw 4
.L9:
        ldr     d31, [x0], 16
        fadd    d0, d0, d31
        cmp     x0, x1
        bne     .L9
        ret
.L10:
        movi    d0, #0
        ret
