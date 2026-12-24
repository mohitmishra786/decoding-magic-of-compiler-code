# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -freciprocal-math -fno-vectorize \
#   -fno-unroll-loops -S -masm=intel c/divide.c
scale:
        test    rsi, rsi
        je      .LBB1_3
        movsd   xmm1, qword ptr [rip + .LCPI1_0]
        divsd   xmm1, xmm0
        xor     eax, eax
.LBB1_2:
        movsd   xmm0, qword ptr [rdi + 8*rax]
        mulsd   xmm0, xmm1
        movsd   qword ptr [rdi + 8*rax], xmm0
        inc     rax
        cmp     rsi, rax
        jne     .LBB1_2
.LBB1_3:
        ret
.LCPI1_0:
        .quad   0x3ff0000000000000
