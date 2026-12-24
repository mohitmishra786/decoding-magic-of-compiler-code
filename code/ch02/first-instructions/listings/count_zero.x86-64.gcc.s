# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
count_zero:
        test    edi, edi
        jne     .L8
        add     DWORD PTR [rsi], 1
.L8:
        ret
