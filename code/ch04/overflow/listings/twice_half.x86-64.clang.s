# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/overflow.c
twice_half:
        mov     eax, edi
        ret
