# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/fields.c
set_mode_packed:
        mov     eax, dword ptr [rdi]
        and     esi, 7
        and     eax, -15
        lea     eax, [rax + 2*rsi]
        mov     word ptr [rdi], ax
        ret
