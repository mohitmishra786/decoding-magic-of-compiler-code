# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/wait.c
twice_plain:
        mov     eax, dword ptr [rdi]
        add     eax, eax
        ret
