// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/power.c
cube_apart:
        mov     w1, #3
        b       power_apart
