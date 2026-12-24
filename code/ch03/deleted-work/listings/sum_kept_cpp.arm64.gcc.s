// GCC 16.2.0, arm64
// g++ -std=c++20 -O2 -S cpp/work.cc
sum_kept_cpp:
        cmp     w1, 0
        ble     .L4
        add     x1, x0, w1, uxtw 2
        mov     w2, 0
.L3:
        ldr     w3, [x0], 4
        add     w2, w2, w3
        cmp     x0, x1
        bne     .L3
        ret
.L4:
        mov     w2, 0
        ret
