// GCC 16.2.0, arm64
// gcc -std=c17 -O1 -S c/induction.c
sum_index:
        cbz     x1, .L8
        mov     x2, x0
        add     x3, x0, x1, lsl 2
        mov     x0, 0
.L7:
        ldrsw   x1, [x2], 4
        add     x0, x0, x1
        cmp     x2, x3
        bne     .L7
.L5:
        ret
.L8:
        mov     x0, 0
        b       .L5
