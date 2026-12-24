# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/poly.c
estrin:
        movsd   xmm1, QWORD PTR [rdi+56]
        movapd  xmm3, xmm0
        movsd   xmm2, QWORD PTR [rdi+40]
        mulsd   xmm3, xmm0
        mulsd   xmm1, xmm0
        addsd   xmm1, QWORD PTR [rdi+48]
        mulsd   xmm2, xmm0
        addsd   xmm2, QWORD PTR [rdi+32]
        mulsd   xmm1, xmm3
        addsd   xmm1, xmm2
        movapd  xmm2, xmm3
        mulsd   xmm2, xmm3
        mulsd   xmm1, xmm2
        movsd   xmm2, QWORD PTR [rdi+24]
        mulsd   xmm2, xmm0
        addsd   xmm2, QWORD PTR [rdi+16]
        mulsd   xmm0, QWORD PTR [rdi+8]
        addsd   xmm0, QWORD PTR [rdi]
        mulsd   xmm2, xmm3
        addsd   xmm2, xmm0
        addsd   xmm1, xmm2
        movapd  xmm0, xmm1
        ret
