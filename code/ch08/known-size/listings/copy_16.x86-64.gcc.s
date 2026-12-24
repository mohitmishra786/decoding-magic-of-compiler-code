# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/copy.c
copy_16:
        movdqu  xmm0, XMMWORD PTR [rsi]
        movups  XMMWORD PTR [rdi], xmm0
        ret
