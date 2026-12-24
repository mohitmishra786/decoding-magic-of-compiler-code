// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_unsigned:
        cbz     w2, .LBB1_4
        mov     x8, x0
        mov     w0, wzr
        mov     w9, w2
.LBB1_2:
        ldr     w10, [x8, w1, uxtw #2]
        subs    x9, x9, #1
        add     w1, w1, #1
        add     w0, w10, w0
        b.ne    .LBB1_2
        ret
.LBB1_4:
        mov     w0, wzr
        ret
