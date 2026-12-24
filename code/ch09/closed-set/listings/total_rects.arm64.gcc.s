// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/closed.cc
total_rects:
        cmp     w1, 0
        ble     .L10
        mov     x2, x0
        add     x1, x0, w1, uxtw 3
        mov     w0, 0
.L9:
        ldp     w4, w3, [x2], 8
        madd    w0, w4, w3, w0
        cmp     x1, x2
        bne     .L9
        ret
.L10:
        mov     w0, 0
        ret
