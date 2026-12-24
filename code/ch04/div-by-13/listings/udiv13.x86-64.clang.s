# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div.c
udiv13:
        mov     eax, edi
        imul    rax, rax, 1321528399
        shr     rax, 34
        ret
