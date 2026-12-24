// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/bits.c
count_by_shift:
        mov     w8, wzr
        cbz     w0, .LBB0_2
.LBB0_1:
        and     w9, w0, #0x1
        lsr     w0, w0, #1
        add     w8, w8, w9
        cbnz    w0, .LBB0_1
.LBB0_2:
        mov     w0, w8
        ret
