// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/ops.c
store:
        str     w1, [x0]
        ret
