// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/sum.c
sum_to:
        cmp     w0, 0
        ble     .L4
        add     w2, w0, 1
        mov     w1, 1
        mov     w0, 0
.L3:
        add     w0, w0, w1
        add     w1, w1, 1
        cmp     w1, w2
        bne     .L3
        ret
.L4:
        mov     w0, 0
        ret
