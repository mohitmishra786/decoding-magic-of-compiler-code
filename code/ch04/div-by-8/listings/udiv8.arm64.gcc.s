// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div8.c
udiv8:
        lsr     w0, w0, 3
        ret
