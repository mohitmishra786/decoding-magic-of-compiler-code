// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/overflow.c
utwice_half:
        and     w0, w0, #0x7fffffff
        ret
