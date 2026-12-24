// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/index.c
sum_unsigned:
        mov     x4, x0
        mov     w0, 0
        cbz     w2, .L9
        add     w2, w2, w1
.L11:
        ldr     w3, [x4, w1, uxtw 2]
        add     w1, w1, 1
        add     w0, w0, w3
        cmp     w2, w1
        bne     .L11
.L9:
        ret
