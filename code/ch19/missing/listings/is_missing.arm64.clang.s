// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/missing.c
is_missing:
        fcmp    d0, d0
        cset    w0, vs
        ret
