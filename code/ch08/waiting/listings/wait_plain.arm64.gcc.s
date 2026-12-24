// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/wait.c
wait_plain:
        ldr     w0, [x0]
        cbz     w0, .L3
        ret
.L3:
        b       .L3
