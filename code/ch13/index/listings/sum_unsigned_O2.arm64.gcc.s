// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_unsigned:
        mov     x4, x0
        cbz     w2, .L10
        add     w2, w2, w1
        mov     w0, 0
.L9:
        ldr     w3, [x4, w1, uxtw 2]
        add     w1, w1, 1
        add     w0, w0, w3
        cmp     w2, w1
        bne     .L9
        ret
.L10:
        mov     w0, 0
        ret
