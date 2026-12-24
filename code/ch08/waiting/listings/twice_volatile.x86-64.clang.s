# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/wait.c
twice_volatile:
        mov     eax, dword ptr [rdi]
        add     eax, dword ptr [rdi]
        ret
