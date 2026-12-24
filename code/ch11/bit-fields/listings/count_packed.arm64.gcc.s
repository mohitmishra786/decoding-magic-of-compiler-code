// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/fields.c
count_packed:
        ldr     w0, [x0]
        ubfx    x0, x0, 4, 12
        ret
