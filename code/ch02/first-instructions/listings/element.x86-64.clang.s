# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
element:
        mov     eax, dword ptr [rdi + 4*rsi]
        ret
