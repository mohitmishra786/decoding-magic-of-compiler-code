# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O2 -march=x86-64-v3 -S -masm=intel c/bits.c
count_by_clear:
        popcnt  eax, edi
        ret
