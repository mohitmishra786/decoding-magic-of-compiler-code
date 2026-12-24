# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fields.c
count_packed:
        movzx   eax, word ptr [rdi]
        shr     eax, 4
        ret
