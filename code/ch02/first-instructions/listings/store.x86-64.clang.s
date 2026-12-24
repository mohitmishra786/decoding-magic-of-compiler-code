# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
store:
        mov     dword ptr [rdi], esi
        ret
