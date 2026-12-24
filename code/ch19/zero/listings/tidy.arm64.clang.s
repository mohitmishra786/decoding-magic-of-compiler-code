// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/zero.c
tidy:
        movi    d1, #0000000000000000
        fadd    d0, d0, d1
        ret
