# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div.c
div13_by_hand:
        movsxd  rax, edi
        imul    rcx, rax, 1321528399
        sar     rcx, 34
        shr     eax, 31
        add     eax, ecx
        ret
