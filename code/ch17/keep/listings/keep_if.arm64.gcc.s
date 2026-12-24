// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/keep.c
keep_if:
        mov     x4, x0
        cbz     x2, .L5
        add     x2, x1, x2, lsl 2
        mov     x0, 0
.L4:
        ldr     w3, [x1]
        cmp     w3, 0
        ble     .L3
        str     w3, [x4, x0, lsl 2]
        add     x0, x0, 1
.L3:
        add     x1, x1, 4
        cmp     x1, x2
        bne     .L4
        ret
.L5:
        mov     x0, 0
        ret
