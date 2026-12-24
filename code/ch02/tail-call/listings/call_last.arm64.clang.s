// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/tail.c
call_last:
        add     w0, w0, #1
        b       step
