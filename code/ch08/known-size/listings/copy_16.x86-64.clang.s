# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/copy.c
copy_16:
        movups  xmm0, xmmword ptr [rsi]
        movups  xmmword ptr [rdi], xmm0
        ret
