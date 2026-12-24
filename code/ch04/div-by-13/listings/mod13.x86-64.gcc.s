# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/div.c
mod13:
        movsxd  rax, edi
        mov     edx, edi
        imul    rax, rax, 1321528399
        sar     edx, 31
        sar     rax, 34
        sub     eax, edx
        lea     edx, [rax+rax*2]
        lea     edx, [rax+rdx*4]
        mov     eax, edi
        sub     eax, edx
        ret
