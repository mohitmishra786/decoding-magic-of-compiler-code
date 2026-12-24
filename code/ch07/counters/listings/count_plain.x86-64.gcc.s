# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counters.c
count_plain:
        test    rsi, rsi
        jle     .L12
        add     QWORD PTR [rdi], rsi
.L12:
        ret
