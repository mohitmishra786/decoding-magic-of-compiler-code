// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/work.c
sum_kept:
        cmp     w1, 0
        ble     .L11
        add     x1, x0, w1, uxtw 2
        mov     w2, 0
.L10:
        ldr     w3, [x0], 4
        add     w2, w2, w3
        cmp     x0, x1
        bne     .L10
        ret
.L11:
        mov     w2, 0
        ret
