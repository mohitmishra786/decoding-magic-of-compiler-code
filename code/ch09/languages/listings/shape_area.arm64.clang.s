// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/shape.c
shape_area:
        ldr     x8, [x0]
        ldr     x1, [x8]
        br      x1
