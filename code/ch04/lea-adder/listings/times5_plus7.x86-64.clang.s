# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lea.c
times5_plus7:
        lea     eax, [rdi + 4*rdi]
        add     eax, 7
        ret
