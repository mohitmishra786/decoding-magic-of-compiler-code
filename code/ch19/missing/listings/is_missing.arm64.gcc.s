// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/missing.c
is_missing:
        fcmp    d0, d0
        cset    w0, vs
        ret
