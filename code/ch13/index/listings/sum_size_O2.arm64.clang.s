// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-tree-vectorize -S c/index.c
sum_size:
        cbz     x2, .LBB2_4
        add     x8, x0, x1, lsl #2
        mov     w0, wzr
.LBB2_2:
        ldr     w9, [x8], #4
        subs    x2, x2, #1
        add     w0, w9, w0
        b.ne    .LBB2_2
        ret
.LBB2_4:
        mov     w0, wzr
        ret
