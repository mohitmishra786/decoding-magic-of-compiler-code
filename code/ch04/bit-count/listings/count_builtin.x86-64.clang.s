# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/bits.c
count_builtin:
        mov     eax, edi
        shr     eax
        and     eax, 1431655765
        sub     edi, eax
        mov     eax, edi
        and     eax, 858993459
        shr     edi, 2
        and     edi, 858993459
        add     edi, eax
        mov     eax, edi
        shr     eax, 4
        add     eax, edi
        and     eax, 252645135
        imul    eax, eax, 16843009
        shr     eax, 24
        ret
