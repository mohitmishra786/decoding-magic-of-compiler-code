# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
area:
        mov     eax, edi
        imul    eax, esi
        ret
