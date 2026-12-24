# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div8.c
odd_by_one:
        and     edi, -2147483647
        xor     eax, eax
        cmp     edi, 1
        sete    al
        ret
