// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/handler.c
run:
        adrp    x0, .L.str
        add     x0, x0, :lo12:.L.str
        b       puts
