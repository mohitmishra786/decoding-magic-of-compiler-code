// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/box.c
through_heap:
        add     w0, w0, #1
        ret
