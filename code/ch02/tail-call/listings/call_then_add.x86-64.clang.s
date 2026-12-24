# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/tail.c
call_then_add:
        push    rax
        inc     edi
        call    step@PLT
        inc     eax
        pop     rcx
        ret
