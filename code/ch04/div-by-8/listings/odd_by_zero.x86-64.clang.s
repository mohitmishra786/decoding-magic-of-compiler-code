# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div8.c
odd_by_zero:
        mov     eax, edi
        and     eax, 1
        ret
