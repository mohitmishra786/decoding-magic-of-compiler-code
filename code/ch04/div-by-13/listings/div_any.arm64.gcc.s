// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/div.c
div_any:
        sdiv    w0, w0, w1
        ret
