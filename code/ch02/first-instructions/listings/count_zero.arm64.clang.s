// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
count_zero:
        cbz     w0, .LBB6_2
        ret
.LBB6_2:
        ldr     w8, [x1]
        add     w8, w8, #1
        str     w8, [x1]
        ret
