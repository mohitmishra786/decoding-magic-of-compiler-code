# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counter.c
other_type:
        mov     DWORD PTR [rdi], 1
        mov     eax, 1
        mov     DWORD PTR [rsi], 0x40000000
        ret
