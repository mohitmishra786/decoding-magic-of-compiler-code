# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/overflow.c
fits:
        test    esi, esi
        setns   al
        add     edi, esi
        cmp     edi, edx
        setle   cl
        and     cl, al
        movzx   eax, cl
        ret
