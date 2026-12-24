# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/missing.c
is_missing:
        xor     eax, eax
        ucomisd xmm0, xmm0
        setp    al
        ret
