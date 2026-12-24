# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/lea.c
two_products:
        lea     eax, [rdi + 8*rdi]
        lea     eax, [rax + 8*rsi]
        sub     eax, esi
        add     eax, 3
        ret
