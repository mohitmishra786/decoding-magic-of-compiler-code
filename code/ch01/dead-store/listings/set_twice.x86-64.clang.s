# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/dead.c
set_twice:
        mov     dword ptr [rdi], 2
        ret
