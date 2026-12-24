// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/swap.c
swap_hidden:
        sbfx    x0, x0, 0, 1
        cbz     x3, .L9
        mov     x4, 0
.L11:
        ldr     w6, [x1, x4, lsl 2]
        ldr     w5, [x2, x4, lsl 2]
        eor     w5, w6, w5
        and     w5, w5, w0
        eor     w6, w6, w5
        str     w6, [x1, x4, lsl 2]
        ldr     w6, [x2, x4, lsl 2]
        eor     w5, w6, w5
        str     w5, [x2, x4, lsl 2]
        add     x4, x4, 1
        cmp     x3, x4
        bne     .L11
.L9:
        ret
