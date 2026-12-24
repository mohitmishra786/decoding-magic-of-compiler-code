// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/invariant.c
with_quotient:
        cbz     x1, .L12
        mov     x4, x0
        add     x1, x0, x1, lsl 2
        mov     w0, 0
.L11:
        ldr     w5, [x4]
        cmp     w5, 0
        ble     .L10
        sdiv    w6, w2, w3
        eor     w5, w6, w5
        add     w0, w0, w5
.L10:
        add     x4, x4, 4
        cmp     x4, x1
        bne     .L11
        ret
.L12:
        mov     w0, 0
        ret
