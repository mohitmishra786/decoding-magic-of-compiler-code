// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div.c
udiv13:
        mov     w1, 60495
        movk    w1, 0x4ec4, lsl 16
        umull   x0, w0, w1
        lsr     x0, x0, 34
        ret
