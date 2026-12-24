# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div.c
div_any:
        mov     eax, edi
        cdq
        idiv    esi
        ret
