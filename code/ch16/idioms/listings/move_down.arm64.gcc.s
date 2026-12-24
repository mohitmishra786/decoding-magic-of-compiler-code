// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/idioms.c
move_down:
        cmp     x1, 1
        bls     .L15
        sub     x1, x1, #1
        lsl     x2, x1, 2
        add     x1, x0, 4
        b       memmove
.L15:
        ret
