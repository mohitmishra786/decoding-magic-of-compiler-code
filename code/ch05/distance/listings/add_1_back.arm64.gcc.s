// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/distance.c
add_1_back:
        cmp     w1, 1
        ble     .L1
        sub     w1, w1, #2
        add     x2, x0, 8
        add     x3, x2, w1, uxtw 2
        ldr     w1, [x0], 4
.L3:
        ldr     w2, [x0]
        add     w1, w1, w2
        str     w1, [x0], 4
        cmp     x0, x3
        bne     .L3
.L1:
        ret
