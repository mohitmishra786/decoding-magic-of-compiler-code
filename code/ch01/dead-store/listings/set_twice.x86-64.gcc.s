# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/dead.c
set_twice:
        mov     DWORD PTR [rdi], 2
        ret
