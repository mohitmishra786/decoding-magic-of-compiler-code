# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-strict-aliasing -S -masm=intel c/counter.c
other_type:
        mov     DWORD PTR [rdi], 1
        mov     DWORD PTR [rsi], 0x40000000
        mov     eax, DWORD PTR [rdi]
        ret
