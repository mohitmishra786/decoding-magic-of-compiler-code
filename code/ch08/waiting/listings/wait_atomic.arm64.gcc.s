// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/wait.c
wait_atomic:
.L10:
        ldar    w1, [x0]
        cbz     w1, .L10
        ret
