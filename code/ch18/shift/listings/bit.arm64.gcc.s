// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/shift.c
bit:
        mov     w1, 1
        lsl     w0, w1, w0
        ret
