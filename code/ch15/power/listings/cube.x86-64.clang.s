# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/power.c
cube:
        mov     eax, edi
        imul    eax, edi
        imul    eax, edi
        ret
