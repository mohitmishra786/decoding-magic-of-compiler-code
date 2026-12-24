# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/sum.c
sum_to:
        test    edi, edi
        jle     .LBB0_1
        lea     eax, [rdi - 1]
        lea     ecx, [rdi - 2]
        imul    rcx, rax
        shr     rcx
        lea     eax, [rcx + 2*rdi]
        dec     eax
        ret
.LBB0_1:
        xor     eax, eax
        ret
