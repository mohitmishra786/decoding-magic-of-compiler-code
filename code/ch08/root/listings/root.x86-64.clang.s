# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/root.c
root:
        xorps   xmm1, xmm1
        ucomiss xmm0, xmm1
        jb      sqrtf@PLT
        sqrtss  xmm0, xmm0
        ret
