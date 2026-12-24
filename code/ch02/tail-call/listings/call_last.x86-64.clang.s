# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/tail.c
call_last:
        inc     edi
        jmp     step@PLT
