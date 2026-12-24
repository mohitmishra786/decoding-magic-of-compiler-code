# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/div.c
mod13:
        movsxd  rax, edi
        imul    rcx, rax, 1321528399
        mov     rdx, rcx
        shr     rdx, 63
        sar     rcx, 34
        add     ecx, edx
        lea     edx, [rcx + 2*rcx]
        lea     ecx, [rcx + 4*rdx]
        sub     eax, ecx
        ret
