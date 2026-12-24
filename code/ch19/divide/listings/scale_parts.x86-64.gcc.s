# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fassociative-math -fno-signed-zeros \
#   -fno-trapping-math -freciprocal-math -fno-tree-vectorize -S \
#   -masm=intel c/divide.c
scale:
        movapd  xmm1, xmm0
        test    rsi, rsi
        je      .L3
        lea     rax, [rdi+rsi*8]
.L5:
        movsd   xmm0, QWORD PTR [rdi]
        add     rdi, 8
        divsd   xmm0, xmm1
        movsd   QWORD PTR [rdi-8], xmm0
        cmp     rdi, rax
        jne     .L5
.L3:
        ret
