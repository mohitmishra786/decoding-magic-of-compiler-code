// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -S c/handler.c
allow_erase:
        adrp    x1, .LANCHOR0
        adrp    x0, erase
        add     x0, x0, :lo12:erase
        str     x0, [x1, #:lo12:.LANCHOR0]
        ret
