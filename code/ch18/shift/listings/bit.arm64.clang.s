// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/shift.c
bit:
        mov     w8, #1
        lsl     w0, w8, w0
        ret
