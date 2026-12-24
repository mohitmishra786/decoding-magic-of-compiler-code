// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/wait.c
wait_atomic:
.LBB2_1:
        ldar    w8, [x0]
        cbz     w8, .LBB2_1
        ret
