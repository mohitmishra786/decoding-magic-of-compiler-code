# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
element:
        mov     eax, DWORD PTR [rdi+rsi*4]
        ret
