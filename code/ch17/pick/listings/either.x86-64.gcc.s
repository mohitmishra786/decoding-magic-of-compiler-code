# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/pick.c
either:
        test    edi, edi
        cmove   rsi, rdx
        mov     eax, DWORD PTR [rsi]
        ret
