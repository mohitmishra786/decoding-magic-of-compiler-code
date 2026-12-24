// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/idioms.c
move_down:
        cmp     x1, #2
        b.lo    .LBB4_2
        lsl     x8, x1, #2
        add     x1, x0, #4
        sub     x2, x8, #4
        b       memmove
.LBB4_2:
        ret
