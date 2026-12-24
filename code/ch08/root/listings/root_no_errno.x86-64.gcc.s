# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-math-errno -S -masm=intel c/root.c
root:
        sqrtss  xmm0, xmm0
        ret
