# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/overflow.c
utwice_half:
        mov     eax, edi
        and     eax, 2147483647
        ret
