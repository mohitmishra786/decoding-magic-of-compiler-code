// Clang 23.1.8, arm64
// clang -std=c17 -O2 -ffinite-math-only -S c/missing.c
is_missing:
        mov     w0, wzr
        ret
