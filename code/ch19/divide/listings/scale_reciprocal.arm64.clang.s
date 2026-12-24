// Clang 23.1.8, arm64
// clang -std=c17 -O2 -freciprocal-math -fno-vectorize \
//   -fno-unroll-loops -S c/divide.c
scale:
        cbz     x1, .LBB1_3
        fmov    d1, #1.00000000
        fdiv    d0, d1, d0
.LBB1_2:
        ldr     d1, [x0]
        subs    x1, x1, #1
        fmul    d1, d1, d0
        str     d1, [x0], #8
        b.ne    .LBB1_2
.LBB1_3:
        ret
