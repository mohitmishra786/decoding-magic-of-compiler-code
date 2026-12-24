# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clones.c
volume:
        push    rax
        call    power
        inc     eax
        pop     rcx
        ret
