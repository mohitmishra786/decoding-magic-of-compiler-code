# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pick.c
larger:
        mov     eax, esi
        cmp     edi, esi
        cmovg   eax, edi
        ret
