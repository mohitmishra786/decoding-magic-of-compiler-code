// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/unroll.c
translate:
        cbz     x2, .L1
        mov     x4, 0
.L3:
        ldrb    w5, [x1, x4]
        ldrb    w5, [x3, x5]
        strb    w5, [x0, x4]
        add     x4, x4, 1
        cmp     x2, x4
        bne     .L3
.L1:
        ret
