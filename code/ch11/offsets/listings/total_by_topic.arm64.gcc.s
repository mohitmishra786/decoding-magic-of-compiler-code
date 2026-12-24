// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/order.c
total_by_topic:
        cmp     w1, 0
        ble     .L4
        mov     w2, 24
        movi    d0, #0
        umaddl  x1, w1, w2, x0
.L3:
        ldr     d31, [x0, 8]
        add     x0, x0, 24
        fadd    d0, d0, d31
        cmp     x0, x1
        bne     .L3
        ret
.L4:
        movi    d0, #0
        ret
