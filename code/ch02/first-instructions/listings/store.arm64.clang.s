// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/ops.c
store:
        str     w1, [x0]
        ret
