// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/sum.c
sum_racy._omp_fn.0:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x0
        str     x21, [sp, 32]
        ldr     w21, [x0, 8]
        bl      omp_get_num_threads
        mov     w19, w0
        bl      omp_get_thread_num
        sdiv    w2, w21, w19
        msub    w1, w2, w19, w21
        cmp     w0, w1
        cinc    w2, w2, lt
        csel    w1, wzr, w1, lt
        madd    w1, w2, w0, w1
        add     w2, w2, w1
        cmp     w1, w2
        bge     .L1
        ldr     x0, [x20]
        sxtw    x1, w1
        ldr     w3, [x20, 12]
.L4:
        ldr     w4, [x0, x1, lsl 2]
        add     x1, x1, 1
        add     w3, w3, w4
        cmp     w2, w1
        bgt     .L4
        str     w3, [x20, 12]
.L1:
        ldr     x21, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
