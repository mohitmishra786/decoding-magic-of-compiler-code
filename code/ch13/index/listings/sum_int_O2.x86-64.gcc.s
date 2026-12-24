# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fno-tree-vectorize -S -masm=intel c/index.c
sum_int:
        test    edx, edx
        jle     .L4
        movsxd  rsi, esi
        mov     edx, edx
        add     rdx, rsi
        lea     rax, [rdi+rsi*4]
        lea     rcx, [rdi+rdx*4]
        xor     edx, edx
.L3:
        add     edx, DWORD PTR [rax]
        add     rax, 4
        cmp     rax, rcx
        jne     .L3
        mov     eax, edx
        ret
.L4:
        xor     edx, edx
        mov     eax, edx
        ret
