// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fassociative-math -fno-signed-zeros \
//   -fno-trapping-math -freciprocal-math -fno-tree-vectorize -S \
//   c/divide.c
scale:
        cbz     x1, .L3
        add     x1, x0, x1, lsl 3
.L5:
        ldr     d31, [x0]
        fdiv    d31, d31, d0
        str     d31, [x0], 8
        cmp     x0, x1
        bne     .L5
.L3:
        ret
