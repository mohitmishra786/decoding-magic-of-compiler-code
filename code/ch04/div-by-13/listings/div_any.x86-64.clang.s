# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div.c
div_any:
        mov     eax, edi
        cdq
        idiv    esi
        ret
