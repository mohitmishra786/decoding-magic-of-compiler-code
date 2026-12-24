// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/attributes.c
sum_of_eights:
        movi    v31.4s, 0
        add     x1, x0, x1, lsl 2
.L14:
        ldr     q30, [x0], 16
        add     v31.4s, v30.4s, v31.4s
        cmp     x1, x0
        bne     .L14
        addv    s31, v31.4s
        fmov    w0, s31
        ret
