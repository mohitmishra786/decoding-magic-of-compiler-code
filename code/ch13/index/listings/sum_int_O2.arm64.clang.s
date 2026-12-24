// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_int:
        cmp     w2, #1
        b.lt    .LBB0_4
        mov     x8, x0
        mov     w0, wzr
        mov     w9, w2
        add     x8, x8, w1, sxtw #2
.LBB0_2:
        ldr     w10, [x8], #4
        subs    x9, x9, #1
        add     w0, w10, w0
        b.ne    .LBB0_2
        ret
.LBB0_4:
        mov     w0, wzr
        ret
