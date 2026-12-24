// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
total:
        cmp     w1, 0
        ble     .L17
        mov     x2, x0
        add     x1, x0, w1, uxtw 2
        mov     w0, 0
.L16:
        ldr     w3, [x2], 4
        add     w0, w0, w3
        cmp     x2, x1
        bne     .L16
        ret
.L17:
        mov     w0, 0
        ret
