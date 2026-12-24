// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/work.c
sum_volatile:
        sub     sp, sp, #16
        str     wzr, [sp, 12]
        cmp     w1, 0
        ble     .L13
        add     x1, x0, w1, uxtw 2
.L15:
        ldr     w2, [sp, 12]
        ldr     w3, [x0], 4
        add     w2, w2, w3
        str     w2, [sp, 12]
        cmp     x0, x1
        bne     .L15
.L13:
        add     sp, sp, 16
        ret
