# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/induction.c
sum_pointer:
        lea     rcx, [rdi+rsi*4]
        cmp     rdi, rcx
        je      .L13
        mov     eax, 0
.L12:
        movsxd  rdx, DWORD PTR [rdi]
        add     rax, rdx
        add     rdi, 4
        cmp     rcx, rdi
        jne     .L12
        ret
.L13:
        mov     eax, 0
        ret
