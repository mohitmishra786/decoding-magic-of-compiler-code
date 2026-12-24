// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -mcpu=neoverse-n2 -S c/div.c
mod13:
        mov     w1, 13
        sdiv    w1, w0, w1
        add     w2, w1, w1, lsl 1
        add     w1, w1, w2, lsl 2
        sub     w0, w0, w1
        ret
