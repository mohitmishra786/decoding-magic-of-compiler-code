// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/keep.c
keep_always:
        mov     x4, x0
        cbz     x2, .L11
        add     x2, x1, x2, lsl 2
        mov     x0, 0
.L10:
        ldr     w3, [x1], 4
        str     w3, [x4, x0, lsl 2]
        cmp     w3, 0
        cinc    x0, x0, gt
        cmp     x1, x2
        bne     .L10
        ret
.L11:
        mov     x0, 0
        ret
