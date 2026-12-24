# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/poly.c
horner:
        movapd  xmm1, xmm0
        movsd   xmm0, QWORD PTR [rdi+56]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+48]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+40]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+32]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+24]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+16]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi+8]
        mulsd   xmm0, xmm1
        addsd   xmm0, QWORD PTR [rdi]
        ret
