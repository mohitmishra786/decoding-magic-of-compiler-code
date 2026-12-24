# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/poly.c
estrin:
        movapd  xmm1, xmm0
        mulsd   xmm1, xmm0
        movupd  xmm2, xmmword ptr [rdi]
        movupd  xmm3, xmmword ptr [rdi + 16]
        movupd  xmm4, xmmword ptr [rdi + 32]
        movupd  xmm5, xmmword ptr [rdi + 48]
        movapd  xmm6, xmm2
        unpckhpd xmm6, xmm3
        unpcklpd xmm0, xmm0
        unpcklpd xmm2, xmm3
        mulpd   xmm6, xmm0
        addpd   xmm6, xmm2
        movapd  xmm2, xmm6
        unpckhpd xmm2, xmm6
        mulsd   xmm2, xmm1
        movapd  xmm3, xmm4
        unpckhpd xmm3, xmm5
        unpcklpd xmm4, xmm5
        mulpd   xmm0, xmm3
        addpd   xmm0, xmm4
        movapd  xmm3, xmm0
        unpckhpd xmm3, xmm0
        mulsd   xmm3, xmm1
        mulsd   xmm1, xmm1
        addsd   xmm2, xmm6
        addsd   xmm0, xmm3
        mulsd   xmm0, xmm1
        addsd   xmm0, xmm2
        ret
