// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/add.c
add_arrays:
        cmp     w3, 0
        ble     .L1
        ubfiz   x3, x3, 2, 32
        mov     x4, 0
.L3:
        ldr     s31, [x1, x4]
        ldr     s30, [x2, x4]
        fadd    s30, s31, s30
        str     s30, [x0, x4]
        add     x4, x4, 4
        cmp     x3, x4
        bne     .L3
.L1:
        ret
