// GCC 16.2.0, arm64
// gcc -std=c17 -O1 -S c/induction.c
sum_pointer:
        mov     x2, x0
        add     x1, x0, x1, lsl 2
        cmp     x0, x1
        beq     .L13
        mov     x0, 0
.L12:
        ldrsw   x3, [x2], 4
        add     x0, x0, x3
        cmp     x1, x2
        bne     .L12
.L10:
        ret
.L13:
        mov     x0, 0
        b       .L10
