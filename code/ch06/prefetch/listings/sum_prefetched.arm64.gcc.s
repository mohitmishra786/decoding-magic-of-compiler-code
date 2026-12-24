// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/gather.c
sum_prefetched:
        mov     x5, x0
        cmp     w2, 0
        ble     .L11
        add     x1, x1, 128
        add     w6, w2, 32
        mov     w3, 32
        mov     w0, 0
.L10:
        cmp     w2, w3
        ble     .L9
        ldr     w4, [x1]
        add     x4, x5, x4, lsl 2
        prfm    PLDL1KEEP, [x4]
.L9:
        ldr     w4, [x1, -128]
        add     w3, w3, 1
        add     x1, x1, 4
        ldr     w4, [x5, x4, lsl 2]
        add     w0, w0, w4
        cmp     w6, w3
        bne     .L10
        ret
.L11:
        mov     w0, 0
        ret
