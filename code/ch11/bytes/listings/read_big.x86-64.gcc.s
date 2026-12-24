# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bytes.c
read_big:
        mov     eax, DWORD PTR [rdi]
        bswap   eax
        ret
