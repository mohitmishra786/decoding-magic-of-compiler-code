// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/shape.c
shape_area:
        ldr     x1, [x0]
        ldr     x2, [x1]
        adrp    x1, rect_area
        add     x1, x1, :lo12:rect_area
        cmp     x2, x1
        bne     .L9
        ldp     w0, w1, [x0, 8]
        mul     w0, w0, w1
        ret
.L9:
        mov     x16, x2
        br      x16
