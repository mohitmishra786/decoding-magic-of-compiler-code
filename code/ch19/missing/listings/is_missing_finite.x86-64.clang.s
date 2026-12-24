# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -ffinite-math-only -S -masm=intel c/missing.c
is_missing:
        xor     eax, eax
        ret
