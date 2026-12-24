# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/clones.c
two_files:
        push    rbp
        push    rbx
        push    rax
        mov     rbx, rsi
        call    weight
        mov     ebp, eax
        mov     rdi, rbx
        call    weight
        add     eax, ebp
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
