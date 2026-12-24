# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/poly.c
horner:
        movsd   xmm1, qword ptr [rdi + 56]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 48]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 40]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 32]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 24]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 16]
        mulsd   xmm1, xmm0
        addsd   xmm1, qword ptr [rdi + 8]
        mulsd   xmm0, xmm1
        addsd   xmm0, qword ptr [rdi]
        ret
