// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/copy.c
copy_16:
        ldr     q0, [x1]
        str     q0, [x0]
        ret
