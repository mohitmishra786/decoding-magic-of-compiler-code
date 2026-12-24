# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/ops.c
from_signed:
        movsx   eax, BYTE PTR [rdi]
        ret
