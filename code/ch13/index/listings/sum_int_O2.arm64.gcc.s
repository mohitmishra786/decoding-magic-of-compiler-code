// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_int:
        cmp     w2, 0
        ble     .L4
        sxtw    x2, w2
        add     x3, x0, w1, sxtw 2
        add     x1, x2, w1, sxtw
        add     x2, x0, x1, lsl 2
        mov     w0, 0
.L3:
        ldr     w1, [x3], 4
        add     w0, w0, w1
        cmp     x3, x2
        bne     .L3
        ret
.L4:
        mov     w0, 0
        ret
