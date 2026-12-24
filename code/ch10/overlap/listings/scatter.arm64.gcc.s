// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/saxpy.c
scatter:
        cmp     w3, 0
        ble     .L34
        ubfiz   x3, x3, 2, 32
        mov     x4, 0
.L36:
        ldrsw   x5, [x2, x4]
        ldr     s30, [x1, x4]
        add     x4, x4, 4
        lsl     x5, x5, 2
        ldr     s31, [x0, x5]
        fadd    s30, s31, s30
        str     s30, [x0, x5]
        cmp     x4, x3
        bne     .L36
.L34:
        ret
