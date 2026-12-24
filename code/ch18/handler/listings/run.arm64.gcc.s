// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/handler.c
run:
        adrp    x0, .LANCHOR0
        ldr     x16, [x0, #:lo12:.LANCHOR0]
        br      x16
