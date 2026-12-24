# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/shift.c
bit:
        mov     ecx, edi
        mov     eax, 1
        shl     eax, cl
        ret
