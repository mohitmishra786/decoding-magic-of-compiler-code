# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/overflow.c
fits:
        add     esi, edi
        cmp     esi, edx
        setle   dl
        xor     eax, eax
        cmp     edi, esi
        setle   al
        and     eax, edx
        ret
