// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/copy.c
copy_16:
        ldp     x2, x3, [x1]
        stp     x2, x3, [x0]
        ret
