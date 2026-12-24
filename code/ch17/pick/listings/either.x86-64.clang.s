# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pick.c
either:
        test    edi, edi
        cmove   rsi, rdx
        mov     eax, dword ptr [rsi]
        ret
