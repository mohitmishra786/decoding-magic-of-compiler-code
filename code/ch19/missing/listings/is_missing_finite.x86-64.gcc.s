# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -ffinite-math-only -S -masm=intel c/missing.c
is_missing:
        xor     eax, eax
        ret
