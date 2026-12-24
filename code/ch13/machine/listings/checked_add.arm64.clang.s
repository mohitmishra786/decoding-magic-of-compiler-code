// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/checked.c
checked_add:
        adds    x8, x0, x1
        cset    w0, vc
        str     x8, [x2]
        ret
