# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -funsafe-math-optimizations -fno-tree-vectorize -S \
#   -masm=intel c/divide.c
scale:
        test    rsi, rsi
        je      .L3
        movsd   xmm1, QWORD PTR .LC1[rip]
        lea     rax, [rdi+rsi*8]
        divsd   xmm1, xmm0
.L5:
        movsd   xmm0, QWORD PTR [rdi]
        add     rdi, 8
        mulsd   xmm0, xmm1
        movsd   QWORD PTR [rdi-8], xmm0
        cmp     rdi, rax
        jne     .L5
.L3:
        ret
.LC1:
        .long   0
        .long   1072693248
