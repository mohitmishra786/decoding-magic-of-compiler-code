// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/bits.c
count_by_shift:
        mov     w1, w0
        mov     w0, 0
        cbz     w1, .L1
.L3:
        and     w2, w1, 1
        lsr     w1, w1, 1
        add     w0, w2, w0
        cbnz    w1, .L3
.L1:
        ret
