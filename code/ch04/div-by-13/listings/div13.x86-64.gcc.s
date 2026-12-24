# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div.c
div13:
        movsxd  rax, edi
        sar     edi, 31
        imul    rax, rax, 1321528399
        sar     rax, 34
        sub     eax, edi
        ret
