// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -S c/add.c
add_1024:
        mov     x3, 0
.L19:
        ldr     q31, [x2, x3]
        ldr     q30, [x1, x3]
        fadd    v30.4s, v31.4s, v30.4s
        str     q30, [x0, x3]
        add     x3, x3, 16
        cmp     x3, 4096
        bne     .L19
        ret
