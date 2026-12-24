# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/copy.c
copy_usually_16:
        cmp     rdx, 16
        jne     .L5
        movdqu  xmm0, XMMWORD PTR [rsi]
        movups  XMMWORD PTR [rdi], xmm0
        ret
.L5:
        jmp     memcpy
