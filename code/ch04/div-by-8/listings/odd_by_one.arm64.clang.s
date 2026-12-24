// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/div8.c
odd_by_one:
        and     w8, w0, #0x80000001
        cmp     w8, #1
        cset    w0, eq
        ret
