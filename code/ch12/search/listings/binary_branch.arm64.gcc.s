// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/search.c
binary_branch:
        mov     x5, x0
        mov     w0, 0
        b       .L35
.L36:
        add     w3, w0, w3, asr 1
        ldr     w4, [x5, w3, sxtw 2]
        cmp     w4, w2
        blt     .L38
        mov     w1, w3
.L35:
        subs    w3, w1, w0
        bgt     .L36
        ret
.L38:
        add     w0, w3, 1
        b       .L35
