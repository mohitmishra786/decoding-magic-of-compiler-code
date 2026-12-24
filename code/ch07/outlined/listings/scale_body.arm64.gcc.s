// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/scale.c
scale._omp_fn.0:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x0
        str     x21, [sp, 32]
        ldr     w21, [x0, 12]
        bl      omp_get_num_threads
        mov     w19, w0
        bl      omp_get_thread_num
        sdiv    w1, w21, w19
        msub    w2, w1, w19, w21
        cmp     w0, w2
        cinc    w1, w1, lt
        csel    w2, wzr, w2, lt
        madd    w0, w1, w0, w2
        add     w1, w1, w0
        cmp     w0, w1
        bge     .L1
        ldr     x2, [x20]
        sxtw    x0, w0
        ldr     s31, [x20, 8]
.L4:
        ldr     s30, [x2, x0, lsl 2]
        fmul    s30, s30, s31
        str     s30, [x2, x0, lsl 2]
        add     x0, x0, 1
        cmp     w1, w0
        bgt     .L4
.L1:
        ldr     x21, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
