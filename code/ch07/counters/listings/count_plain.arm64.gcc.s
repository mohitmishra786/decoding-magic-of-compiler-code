// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/counters.c
count_plain:
        cmp     x1, 0
        ble     .L10
        ldr     x2, [x0]
        add     x2, x2, x1
        str     x2, [x0]
.L10:
        ret
