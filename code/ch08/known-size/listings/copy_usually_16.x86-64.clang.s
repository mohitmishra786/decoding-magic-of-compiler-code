# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/copy.c
copy_usually_16:
        jmp     memcpy@PLT
