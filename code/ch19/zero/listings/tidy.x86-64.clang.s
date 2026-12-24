# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/zero.c
tidy:
        xorpd   xmm1, xmm1
        addsd   xmm0, xmm1
        ret
