# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/power.c
cube:
        mov     eax, edi
        imul    eax, edi
        imul    eax, edi
        ret
