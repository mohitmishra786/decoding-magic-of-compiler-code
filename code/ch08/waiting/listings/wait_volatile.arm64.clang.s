// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/wait.c
wait_volatile:
.LBB1_1:
        ldr     w8, [x0]
        cbz     w8, .LBB1_1
        ret
