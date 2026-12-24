// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/attributes.c
checked_total:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        cmp     w1, 0
        ble     .L18
        mov     x19, 0
        mov     w20, 0
        stp     x21, x22, [sp, 32]
        mov     x22, x0
        sxtw    x21, w1
        b       .L17
.L16:
        add     x19, x19, 1
        add     w20, w20, w1
        cmp     x19, x21
        beq     .L21
.L17:
        ldr     w1, [x22, x19, lsl 2]
        tbz     w1, #31, .L16
        mov     w0, w19
        bl      report
        ldr     w1, [x22, x19, lsl 2]
        add     x19, x19, 1
        add     w20, w20, w1
        cmp     x19, x21
        bne     .L17
.L21:
        mov     w0, w20
        ldp     x21, x22, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
.L18:
        mov     w20, 0
        mov     w0, w20
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
