// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/closed.cc
total_squares:
        cmp     w1, 0
        ble     .L15
        mov     x2, x0
        add     x1, x0, w1, uxtw 2
        mov     w0, 0
.L14:
        ldr     w3, [x2], 4
        madd    w0, w3, w3, w0
        cmp     x2, x1
        bne     .L14
        ret
.L15:
        mov     w0, 0
        ret
