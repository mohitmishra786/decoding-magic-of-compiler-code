// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/idioms.c
ones:
        cbz     x1, .L6
        add     x1, x0, x1, lsl 2
        mov     w2, 1
.L8:
        str     w2, [x0], 4
        cmp     x0, x1
        bne     .L8
.L6:
        ret
