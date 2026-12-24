// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/search.c
binary_branch:
        mov     x5, x0
        mov     w0, 0
        b       .L17
.L18:
        sub     w3, w1, w0
        add     w3, w0, w3, asr 1
        ldr     w4, [x5, w3, sxtw 2]
        cmp     w4, w2
        blt     .L20
        mov     w1, w3
.L17:
        cmp     w1, w0
        bgt     .L18
        ret
.L20:
        add     w0, w3, 1
        b       .L17
