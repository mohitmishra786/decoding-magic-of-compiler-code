// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/days.c
is_space:
        mov     w8, #15
        sub     w9, w0, #9
        movk    w8, #128, lsl #16
        cmp     w9, #24
        lsr     w8, w8, w9
        cset    w9, lo
        cmp     w0, #13
        and     w8, w9, w8
        csinc   w0, w8, wzr, ne
        ret
