// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -funsafe-math-optimizations -fno-tree-vectorize -S \
//   c/divide.c
scale:
        cbz     x1, .L3
        fmov    d31, 1.0e+0
        add     x1, x0, x1, lsl 3
        fdiv    d31, d31, d0
.L5:
        ldr     d0, [x0]
        fmul    d0, d0, d31
        str     d0, [x0], 8
        cmp     x0, x1
        bne     .L5
.L3:
        ret
