# GCC 16.2.0, x86-64
# gcc -std=c17 -O1 -S -masm=intel c/induction.c
sum_index:
        test    rsi, rsi
        je      .L8
        mov     rax, rdi
        lea     rsi, [rdi+rsi*4]
        mov     edx, 0
.L7:
        movsxd  rcx, DWORD PTR [rax]
        add     rdx, rcx
        add     rax, 4
        cmp     rax, rsi
        jne     .L7
.L5:
        mov     rax, rdx
        ret
.L8:
        mov     edx, 0
        jmp     .L5
