# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/args.c
mixed:
        movaps  xmm0, xmm1
        ret
