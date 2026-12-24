// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/sum.c
sum_reduced._omp_fn.0:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        mov     x20, x0
        str     x21, [sp, 32]
        ldr     w21, [x0, 8]
        bl      omp_get_num_threads
        mov     w19, w0
        bl      omp_get_thread_num
        sdiv    w3, w21, w19
        msub    w2, w3, w19, w21
        cmp     w0, w2
        cinc    w3, w3, lt
        csel    w2, wzr, w2, lt
        madd    w2, w3, w0, w2
        mov     w0, 0
        add     w3, w3, w2
        cmp     w2, w3
        bge     .L11
        ldr     x5, [x20]
        sxtw    x2, w2
.L12:
        ldr     w4, [x5, x2, lsl 2]
        add     x2, x2, 1
        add     w0, w0, w4
        cmp     w3, w2
        bgt     .L12
.L11:
        add     x1, x20, 12
        bl      __aarch64_ldadd4_relax
        ldr     x21, [sp, 32]
        ldp     x19, x20, [sp, 16]
        ldp     x29, x30, [sp], 48
        ret
