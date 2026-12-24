# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pick.c
larger:
        cmp     esi, edi
        mov     eax, edi
        cmovge  eax, esi
        ret
