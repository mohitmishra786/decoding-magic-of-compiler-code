// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/gather.c
sum_picked:
        mov     x4, x0
        cmp     w2, 0
        ble     .L4
        add     x2, x1, w2, uxtw 2
        mov     w0, 0
.L3:
        ldr     w3, [x1], 4
        ldr     w3, [x4, x3, lsl 2]
        add     w0, w0, w3
        cmp     x2, x1
        bne     .L3
        ret
.L4:
        mov     w0, 0
        ret
