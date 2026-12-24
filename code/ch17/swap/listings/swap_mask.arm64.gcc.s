// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/swap.c
swap_mask:
        cbz     x3, .L1
        and     w8, w0, 1
        mov     x4, 0
        mov     w0, w8
.L3:
        ldr     w6, [x2, x4, lsl 2]
        cmp     w0, 0
        ldr     w5, [x1, x4, lsl 2]
        csel    w7, w6, w5, ne
        eor     w5, w5, w6
        str     w7, [x1, x4, lsl 2]
        mul     w5, w5, w8
        ldr     w6, [x2, x4, lsl 2]
        eor     w5, w6, w5
        str     w5, [x2, x4, lsl 2]
        add     x4, x4, 1
        cmp     x3, x4
        bne     .L3
.L1:
        ret
