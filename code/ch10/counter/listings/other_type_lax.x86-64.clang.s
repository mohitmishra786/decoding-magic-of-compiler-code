# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fno-strict-aliasing -S -masm=intel c/counter.c
other_type:
        mov     dword ptr [rdi], 1
        mov     dword ptr [rsi], 1073741824
        mov     eax, dword ptr [rdi]
        ret
