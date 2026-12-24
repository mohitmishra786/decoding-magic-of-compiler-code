# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/ops.c
count_zero:
        test    edi, edi
        je      .LBB6_1
        ret
.LBB6_1:
        inc     dword ptr [rsi]
        ret
