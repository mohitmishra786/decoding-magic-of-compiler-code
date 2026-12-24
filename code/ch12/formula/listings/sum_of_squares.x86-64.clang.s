# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/formula.c
sum_of_squares:
        test    edi, edi
        je      .LBB0_1
        lea     eax, [rdi - 1]
        lea     ecx, [rdi - 2]
        imul    rcx, rax
        lea     eax, [rdi - 3]
        imul    eax, ecx
        shr     eax
        imul    eax, eax, 1431655766
        add     eax, edi
        shr     rcx
        lea     ecx, [rcx + 2*rcx]
        add     eax, ecx
        dec     eax
        ret
.LBB0_1:
        xor     eax, eax
        ret
