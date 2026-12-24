# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/attributes.c
twice_pure:
        push    rax
        call    look_up_pure@PLT
        add     eax, eax
        pop     rcx
        ret
