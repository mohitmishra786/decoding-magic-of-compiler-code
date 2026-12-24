# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/idioms.c
clear:
        test    rsi, rsi
        je      .LBB0_1
        mov     rdx, rsi
        shl     rdx, 2
        xor     esi, esi
        jmp     memset@PLT
.LBB0_1:
        ret
