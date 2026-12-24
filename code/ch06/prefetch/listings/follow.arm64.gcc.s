// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/gather.c
follow:
        cmp     w2, 0
        ble     .L14
        mov     w3, 0
.L15:
        add     w3, w3, 1
        ldr     w1, [x0, w1, uxtw 2]
        cmp     w2, w3
        bne     .L15
.L14:
        mov     w0, w1
        ret
