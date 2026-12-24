// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/helper.c
weigh_unknown:
        stp     x29, x30, [sp, -64]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        cmp     w1, 0
        ble     .L26
        mov     x19, x0
        stp     x21, x22, [sp, 32]
        add     x22, x0, w1, uxtw 2
        str     x23, [sp, 48]
        mov     w23, w2
        mov     w20, 0
.L25:
        ldr     w21, [x19], 4
        mov     w0, w23
        bl      weight_unknown
        madd    w20, w21, w0, w20
        cmp     x19, x22
        bne     .L25
        ldr     x23, [sp, 48]
        mov     w0, w20
        ldp     x21, x22, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 64
        ret
.L26:
        mov     w20, 0
        mov     w0, w20
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 64
        ret
