// GCC 16.2.0, arm64
// gcc -std=c17 -O2 -fopenmp -S c/sum.c
sum_atomic._omp_fn.0:
        stp     x29, x30, [sp, -48]!
        mov     x29, sp
        stp     x19, x20, [sp, 16]
        stp     x21, x22, [sp, 32]
        mov     x21, x0
        ldr     w22, [x0, 16]
        bl      omp_get_num_threads
        mov     w19, w0
        bl      omp_get_thread_num
        sdiv    w20, w22, w19
        msub    w1, w20, w19, w22
        cmp     w0, w1
        cinc    w20, w20, lt
        csel    w1, wzr, w1, lt
        madd    w19, w20, w0, w1
        add     w20, w20, w19
        cmp     w19, w20
        bge     .L17
        ldr     x22, [x21]
        sxtw    x19, w19
.L20:
        ldr     x1, [x21, 8]
        ldr     w0, [x22, x19, lsl 2]
        add     x19, x19, 1
        bl      __aarch64_ldadd4_relax
        cmp     w20, w19
        bgt     .L20
.L17:
        ldp     x19, x20, [sp, 16]
        ldp     x21, x22, [sp, 32]
        ldp     x29, x30, [sp], 48
        ret
