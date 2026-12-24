// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div.c
div13_by_hand:
        mov     w1, 60495
        movk    w1, 0x4ec4, lsl 16
        smull   x1, w0, w1
        asr     x1, x1, 34
        add     w0, w1, w0, lsr 31
        ret
