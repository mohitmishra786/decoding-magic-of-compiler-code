// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/levels.c
add_to:
        cmp     w2, 0
        ble     .L1
        ubfiz   x2, x2, 2, 32
        mov     x3, 0
.L3:
        ldr     w4, [x0, x3]
        ldr     w5, [x1, x3]
        add     w4, w4, w5
        str     w4, [x0, x3]
        add     x3, x3, 4
        cmp     x2, x3
        bne     .L3
.L1:
        ret
