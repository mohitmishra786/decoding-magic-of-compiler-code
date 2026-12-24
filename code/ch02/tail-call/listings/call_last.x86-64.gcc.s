# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/tail.c
call_last:
        add     edi, 1
        jmp     step
