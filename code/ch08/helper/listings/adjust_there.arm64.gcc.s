// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/helper.c
adjust_there:
        cmp     w1, 0
        ble     .L13
        stp     x29, x30, [sp, -32]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x19, x0
        add     x20, x0, w1, uxtw 2
.L10:
        ldr     w0, [x19]
        bl      brighter_there
        str     w0, [x19], 4
        cmp     x19, x20
        bne     .L10
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 32
        ret
.L13:
        ret
