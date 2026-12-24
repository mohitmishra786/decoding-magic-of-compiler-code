// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/overflow.c
utwice_half:
        and     w0, w0, 2147483647
        ret
