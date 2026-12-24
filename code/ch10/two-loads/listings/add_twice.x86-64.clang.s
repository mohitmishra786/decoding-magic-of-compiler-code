# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/add.c
add_twice:
        mov     eax, dword ptr [rdx]
        add     dword ptr [rdi], eax
        mov     eax, dword ptr [rdx]
        add     dword ptr [rsi], eax
        ret
