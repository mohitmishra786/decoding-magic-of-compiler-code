# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/bits.c
count_swar:
        mov     eax, edi
        shr     eax
        and     eax, 1431655765
        sub     edi, eax
        mov     edx, edi
        shr     edi, 2
        and     edx, 858993459
        and     edi, 858993459
        add     edx, edi
        mov     eax, edx
        shr     eax, 4
        add     eax, edx
        and     eax, 252645135
        imul    eax, eax, 16843009
        shr     eax, 24
        ret
