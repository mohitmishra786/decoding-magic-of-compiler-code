// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div8.c
odd_by_zero:
        and     w0, w0, 1
        ret
