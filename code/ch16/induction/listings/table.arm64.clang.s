// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-vectorize -fno-unroll-loops -S \
//   c/induction.c
table:
        cbz     x1, .LBB0_3
        mov     w8, #5
.LBB0_2:
        subs    x1, x1, #1
        str     w8, [x0], #4
        add     w8, w8, w2
        b.ne    .LBB0_2
.LBB0_3:
        ret
