# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/sum.c
sum_to:
        test    edi, edi
        jle     .L4
        lea     ecx, [rdi+1]
        xor     edx, edx
        and     edi, 1
        mov     eax, 1
        je      .L3
        mov     eax, 2
        mov     edx, 1
        cmp     eax, ecx
        je      .L1
.L3:
        lea     edx, [rdx+1+rax*2]
        add     eax, 2
        cmp     eax, ecx
        jne     .L3
.L1:
        mov     eax, edx
        ret
.L4:
        xor     edx, edx
        mov     eax, edx
        ret
