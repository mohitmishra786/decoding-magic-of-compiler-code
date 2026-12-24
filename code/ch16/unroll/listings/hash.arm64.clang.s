// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/unroll.c
hash:
        mov     w8, wzr
        cbz     x1, .LBB3_2
.LBB3_1:
        ldrb    w9, [x0], #1
        subs    x1, x1, #1
        sub     w9, w9, w8
        add     w8, w9, w8, lsl #5
        b.ne    .LBB3_1
.LBB3_2:
        mov     w0, w8
        ret
