# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
from_unsigned:
        movzx   eax, byte ptr [rdi]
        ret
