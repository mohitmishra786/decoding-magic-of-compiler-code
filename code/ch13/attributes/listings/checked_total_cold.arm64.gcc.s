// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/attributes.c
checked_total_cold:
        cmp     w1, 0
        ble     .L26
        mov     x5, x0
        sxtw    x4, w1
        mov     w3, 0
        mov     x1, 0
.L29:
        ldr     w2, [x5, x1, lsl 2]
        tbnz    w2, #31, .L34
        add     x1, x1, 1
        add     w3, w3, w2
        cmp     x1, x4
        bne     .L29
        mov     w0, w3
        ret
.L26:
        mov     w3, 0
        mov     w0, w3
        ret
.L34:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
.L30:
        mov     w0, w1
        stp     x1, x4, [sp, 16]
        str     w3, [sp, 36]
        str     x5, [sp, 40]
        bl      report_cold
        ldp     x1, x4, [sp, 16]
        ldr     x5, [sp, 40]
        ldr     w3, [sp, 36]
        ldr     w2, [x5, x1, lsl 2]
.L24:
        add     x1, x1, 1
        add     w3, w3, w2
        cmp     x1, x4
        beq     .L35
        ldr     w2, [x5, x1, lsl 2]
        tbz     w2, #31, .L24
        b       .L30
.L35:
        mov     w0, w3
        ldp     x29, x30, [sp], 48
        ret
