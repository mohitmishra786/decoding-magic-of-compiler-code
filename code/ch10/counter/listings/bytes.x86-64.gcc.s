# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counter.c
bytes:
        mov     DWORD PTR [rdi], 1
        mov     BYTE PTR [rsi], 2
        mov     eax, DWORD PTR [rdi]
        ret
