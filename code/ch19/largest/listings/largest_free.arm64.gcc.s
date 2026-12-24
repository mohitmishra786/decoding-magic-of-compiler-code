// GCC 16.2.0, arm64
// gcc -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S \
//   c/largest.c
largest:
        ldr     s0, [x0]
        cmp     x1, 1
        bls     .L1
        sub     x2, x1, #2
        cmp     x2, 2
        bls     .L5
        sub     x5, x1, #1
        add     x2, x0, 4
        dup     v3.4s, v0.s[0]
        lsr     x3, x5, 2
        add     x4, x2, x3, lsl 4
.L4:
        ldr     q30, [x2], 16
        fmaxnm  v3.4s, v3.4s, v30.4s
        cmp     x2, x4
        bne     .L4
        fmaxnmv s3, v3.4s
        lsl     x3, x3, 2
        add     x2, x3, 1
        fmov    s0, s3
        cmp     x5, x3
        beq     .L1
.L3:
        ldr     s2, [x0, x2, lsl 2]
        add     x3, x2, 1
        fmaxnm  s0, s0, s2
        cmp     x1, x3
        bls     .L1
        add     x0, x0, x2, lsl 2
        add     x2, x2, 2
        ldr     s1, [x0, 4]
        fmaxnm  s0, s0, s1
        cmp     x1, x2
        bls     .L1
        ldr     s31, [x0, 8]
        fmaxnm  s0, s0, s31
.L1:
        ret
.L5:
        mov     x2, 1
        b       .L3
