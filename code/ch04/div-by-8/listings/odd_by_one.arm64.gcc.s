// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div8.c
odd_by_one:
        cmp     w0, 0
        and     w0, w0, 1
        csneg   w0, w0, w0, ge
        cmp     w0, 1
        cset    w0, eq
        ret
