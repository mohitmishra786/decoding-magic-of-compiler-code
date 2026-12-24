// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/recursion.c
fibonacci_loop:
        mov     w8, wzr
        cbz     w0, .LBB3_3
        mov     w9, #1
.LBB3_2:
        mov     w10, w8
        mov     w8, w9
        subs    w0, w0, #1
        add     w9, w9, w10
        b.ne    .LBB3_2
.LBB3_3:
        mov     w0, w8
        ret
