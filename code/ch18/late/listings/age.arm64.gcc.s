// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/late.c
age:
        ldr     w0, [x0, 4]
        ret
