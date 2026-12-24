# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/bits.c
count_by_clear:
        xor     eax, eax
        popcnt  eax, edi
        ret
