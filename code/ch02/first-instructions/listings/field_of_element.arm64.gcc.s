// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
field_of_element:
        add     x1, x1, x1, lsl 1
        add     x1, x0, x1, lsl 2
        ldr     w0, [x1, 8]
        ret
