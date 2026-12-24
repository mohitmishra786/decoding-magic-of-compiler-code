# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/keep.c
keep_if:
        test    rdx, rdx
        je      .L5
        lea     rcx, [rsi+rdx*4]
        xor     edx, edx
.L4:
        mov     eax, DWORD PTR [rsi]
        test    eax, eax
        jle     .L3
        mov     DWORD PTR [rdi+rdx*4], eax
        add     rdx, 1
.L3:
        add     rsi, 4
        cmp     rsi, rcx
        jne     .L4
        mov     rax, rdx
        ret
.L5:
        xor     edx, edx
        mov     rax, rdx
        ret
