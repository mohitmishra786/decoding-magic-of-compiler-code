// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/invariant.c
with_product:
        cbz     x1, .L5
        mul     w3, w3, w2
        mov     x5, x0
        add     x1, x0, x1, lsl 2
        mov     w0, 0
.L4:
        ldr     w4, [x5], 4
        cmp     w4, 0
        eor     w4, w4, w3
        add     w4, w0, w4
        csel    w0, w0, w4, le
        cmp     x5, x1
        bne     .L4
        ret
.L5:
        mov     w0, 0
        ret
