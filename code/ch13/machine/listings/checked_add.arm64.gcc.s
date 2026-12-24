// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/checked.c
checked_add:
        adds    x0, x0, x1
        str     x0, [x2]
        cset    w0, vc
        ret
