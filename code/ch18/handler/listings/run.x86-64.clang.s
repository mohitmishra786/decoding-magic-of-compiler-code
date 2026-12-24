# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/handler.c
run:
        lea     rdi, [rip + .L.str]
        jmp     puts@PLT
