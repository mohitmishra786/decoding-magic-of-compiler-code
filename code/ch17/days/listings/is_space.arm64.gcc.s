// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/days.c
is_space:
        sub     w1, w0, #9
        cmp     w0, 32
        ccmp    w1, 4, 0, ne
        cset    w0, ls
        ret
