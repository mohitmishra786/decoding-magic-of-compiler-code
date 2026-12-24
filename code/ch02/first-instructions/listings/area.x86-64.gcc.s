# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
area:
        mov     eax, edi
        imul    eax, esi
        ret
