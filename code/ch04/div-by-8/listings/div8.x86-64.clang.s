# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div8.c
div8:
        lea     eax, [rdi + 7]
        test    edi, edi
        cmovns  eax, edi
        sar     eax, 3
        ret
