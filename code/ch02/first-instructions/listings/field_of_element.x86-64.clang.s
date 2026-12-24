# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
field_of_element:
        lea     rax, [rsi + 2*rsi]
        mov     eax, dword ptr [rdi + 4*rax + 8]
        ret
