# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/add.c
add_arrays:
        test    ecx, ecx
        jle     .L1
        mov     ecx, ecx
        xor     eax, eax
        sal     rcx, 2
.L3:
        movss   xmm0, DWORD PTR [rsi+rax]
        addss   xmm0, DWORD PTR [rdx+rax]
        movss   DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rcx, rax
        jne     .L3
.L1:
        ret
