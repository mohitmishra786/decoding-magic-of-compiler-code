// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/dead.c
set_twice:
        mov     w1, 2
        str     w1, [x0]
        ret
