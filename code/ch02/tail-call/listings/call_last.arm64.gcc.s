// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/tail.c
call_last:
        add     w0, w0, 1
        b       step
