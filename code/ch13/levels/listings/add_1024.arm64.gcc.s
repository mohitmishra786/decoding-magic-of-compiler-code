// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/levels.c
add_1024:
        mov     x2, 0
.L7:
        ldr     q31, [x0, x2]
        ldr     q30, [x1, x2]
        add     v30.4s, v31.4s, v30.4s
        str     q30, [x0, x2]
        add     x2, x2, 16
        cmp     x2, 4096
        bne     .L7
        ret
