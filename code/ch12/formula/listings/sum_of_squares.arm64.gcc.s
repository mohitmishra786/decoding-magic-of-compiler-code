// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/formula.c
sum_of_squares:
        mov     w2, w0
        cbz     w0, .L4
        mov     w1, 0
        mov     w0, 0
.L3:
        madd    w0, w1, w1, w0
        add     w1, w1, 1
        cmp     w2, w1
        bne     .L3
        ret
.L4:
        mov     w0, 0
        ret
