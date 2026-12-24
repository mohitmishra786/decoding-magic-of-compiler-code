// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/zero.c
tidy:
        movi    d31, #0
        fadd    d0, d0, d31
        ret
