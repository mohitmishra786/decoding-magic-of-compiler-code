# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/idioms.c
clear:
        test    rsi, rsi
        je      .L1
        lea     rdx, [0+rsi*4]
        xor     esi, esi
        jmp     memset
.L1:
        ret
