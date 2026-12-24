# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/box.c
through_heap:
        lea     eax, [rdi + 1]
        ret
