// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/dead.c
set_twice:
        mov     w8, #2
        str     w8, [x0]
        ret
