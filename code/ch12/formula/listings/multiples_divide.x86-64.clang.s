# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/formula.c
multiples_divide:
        mov     eax, edi
        xor     edx, edx
        div     esi
        cmp     edx, 1
        sbb     eax, -1
        ret
