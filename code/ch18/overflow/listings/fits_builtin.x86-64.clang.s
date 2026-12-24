# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/overflow.c
fits_builtin:
        add     edi, esi
        setno   al
        cmp     edi, edx
        setle   cl
        and     cl, al
        movzx   eax, cl
        ret
