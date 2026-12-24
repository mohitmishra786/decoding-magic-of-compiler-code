// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/total.c
total_digits:
        mov     x2, x0
        mov     x0, 0
        cmp     x2, x1
        bcs     .L12
.L14:
        ldrb    w3, [x2], 1
        cmp     w3, 44
        bne     .L14
.L15:
        ldrb    w3, [x2], 1
        cmp     w3, 44
        bne     .L15
        ldrb    w3, [x2]
        sub     w3, w3, #48
        and     w4, w3, 255
        cmp     w4, 9
        bhi     .L18
        mov     x4, 0
.L17:
        add     x4, x4, x4, lsl 2
        sxtw    x3, w3
        add     x4, x3, x4, lsl 1
        ldrb    w3, [x2, 1]!
        sub     w3, w3, #48
        and     w5, w3, 255
        cmp     w5, 9
        bls     .L17
        add     x0, x0, x4
.L18:
        ldrb    w3, [x2], 1
        cmp     w3, 10
        bne     .L18
        cmp     x1, x2
        bhi     .L14
.L12:
        ret
