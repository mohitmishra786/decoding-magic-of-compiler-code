# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div.c
div13:
        movsxd  rax, edi
        imul    rax, rax, 1321528399
        mov     rcx, rax
        shr     rcx, 63
        sar     rax, 34
        add     eax, ecx
        ret
