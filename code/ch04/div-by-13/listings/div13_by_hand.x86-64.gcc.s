# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div.c
div13_by_hand:
        movsxd  rax, edi
        shr     edi, 31
        imul    rax, rax, 1321528399
        sar     rax, 34
        add     eax, edi
        ret
