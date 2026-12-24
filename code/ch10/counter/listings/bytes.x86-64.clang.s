# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/counter.c
bytes:
        mov     dword ptr [rdi], 1
        mov     byte ptr [rsi], 2
        mov     eax, dword ptr [rdi]
        ret
