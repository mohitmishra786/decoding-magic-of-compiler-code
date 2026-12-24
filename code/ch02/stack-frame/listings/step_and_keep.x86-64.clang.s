# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/frame.c
step_and_keep:
        push    rbx
        mov     ebx, edi
        call    step@PLT
        add     eax, ebx
        pop     rbx
        ret
