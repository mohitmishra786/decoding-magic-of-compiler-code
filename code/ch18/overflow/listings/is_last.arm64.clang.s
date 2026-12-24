// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/overflow.c
is_last:
        mov     w0, wzr
        ret
