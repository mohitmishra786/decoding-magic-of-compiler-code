// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/lea.c
times5_plus7:
        add     w0, w0, w0, lsl 2
        add     w0, w0, 7
        ret
