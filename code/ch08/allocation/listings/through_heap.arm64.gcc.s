// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/box.c
through_heap:
        add     w0, w0, 1
        ret
