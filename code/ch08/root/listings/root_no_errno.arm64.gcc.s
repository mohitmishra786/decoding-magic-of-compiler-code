// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fno-math-errno -S c/root.c
root:
        fsqrt   s0, s0
        ret
