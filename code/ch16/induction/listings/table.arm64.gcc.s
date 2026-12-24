// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-tree-vectorize -S c/induction.c
table:
        cbz     x1, .L1
        add     x1, x0, x1, lsl 2
        mov     w3, 5
.L3:
        str     w3, [x0], 4
        add     w3, w3, w2
        cmp     x0, x1
        bne     .L3
.L1:
        ret
