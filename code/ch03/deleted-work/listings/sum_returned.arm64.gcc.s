// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/work.c
sum_returned:
        cmp     w1, 0
        ble     .L6
        mov     x2, x0
        add     x1, x0, w1, uxtw 2
        mov     w0, 0
.L5:
        ldr     w3, [x2], 4
        add     w0, w0, w3
        cmp     x2, x1
        bne     .L5
        ret
.L6:
        mov     w0, 0
        ret
