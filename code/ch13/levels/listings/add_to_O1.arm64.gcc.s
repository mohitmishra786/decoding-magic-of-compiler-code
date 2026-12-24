// GCC 16.2.0, arm64
// gcc -std=c17 -O1 -S c/levels.c
add_to:
        cmp     w2, 0
        ble     .L1
        sbfiz   x5, x2, 2, 32
        mov     x2, 0
.L3:
        ldr     w3, [x0, x2]
        ldr     w4, [x1, x2]
        add     w3, w3, w4
        str     w3, [x0, x2]
        add     x2, x2, 4
        cmp     x2, x5
        bne     .L3
.L1:
        ret
