// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_size:
        cbz     x2, .L15
        add     x2, x2, x1
        add     x3, x0, x1, lsl 2
        add     x2, x0, x2, lsl 2
        mov     w0, 0
.L14:
        ldr     w1, [x3], 4
        add     w0, w0, w1
        cmp     x3, x2
        bne     .L14
        ret
.L15:
        mov     w0, 0
        ret
