# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/attributes.c
twice:
        push    rbp
        push    rbx
        push    rax
        mov     ebx, edi
        call    look_up@PLT
        mov     ebp, eax
        mov     edi, ebx
        call    look_up@PLT
        add     eax, ebp
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
