// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/scale.c
scale:
        stp     x29, x30, [sp, -32]!
        mov     w3, 0
        mov     w2, 0
        mov     x29, sp
        str     x0, [sp, 16]
        adrp    x0, scale._omp_fn.0
        add     x0, x0, :lo12:scale._omp_fn.0
        str     s0, [sp, 24]
        str     w1, [sp, 28]
        add     x1, sp, 16
        bl      GOMP_parallel
        ldp     x29, x30, [sp], 32
        ret
