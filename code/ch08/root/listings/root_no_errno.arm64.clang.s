// Clang 23.1.8, arm64
// clang -std=c17 -O2 -fno-math-errno -S c/root.c
root:
        fsqrt   s0, s0
        ret
