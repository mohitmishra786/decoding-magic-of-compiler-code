// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/helper.c
weigh:
        cmp     w1, 0
        ble     .L17
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        str     x19, [sp, 16]
        mov     x19, x0
        mov     w0, w2
        str     w1, [sp, 44]
        bl      weight
        mov     w4, w0
        ldr     w1, [sp, 44]
        mov     x2, x19
        mov     w0, 0
        add     x3, x19, w1, uxtw 2
.L16:
        ldr     w1, [x2], 4
        madd    w0, w4, w1, w0
        cmp     x2, x3
        bne     .L16
        ldr     x19, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
.L17:
        mov     w0, 0
        ret
