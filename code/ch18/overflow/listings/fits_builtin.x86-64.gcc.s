# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/overflow.c
fits_builtin:
        xor     eax, eax
        add     edi, esi
        seto    al
        cmp     edi, edx
        setle   dl
        xor     eax, 1
        and     eax, edx
        ret
