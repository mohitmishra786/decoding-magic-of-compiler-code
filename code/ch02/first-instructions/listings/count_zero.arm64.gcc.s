// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
count_zero:
        cbnz    w0, .L8
        ldr     w0, [x1]
        add     w0, w0, 1
        str     w0, [x1]
.L8:
        ret
