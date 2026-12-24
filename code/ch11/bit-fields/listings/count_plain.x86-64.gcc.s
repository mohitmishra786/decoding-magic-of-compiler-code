# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/fields.c
count_plain:
        movzx   eax, WORD PTR [rdi+2]
        ret
