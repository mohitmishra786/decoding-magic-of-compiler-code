# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/levels.c
add_to:
        test    edx, edx
        jle     .L1
        movsxd  rdx, edx
        lea     rcx, [0+rdx*4]
        mov     eax, 0
.L3:
        mov     edx, DWORD PTR [rsi+rax]
        add     DWORD PTR [rdi+rax], edx
        add     rax, 4
        cmp     rax, rcx
        jne     .L3
.L1:
        ret
