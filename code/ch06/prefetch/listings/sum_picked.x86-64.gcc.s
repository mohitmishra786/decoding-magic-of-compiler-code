# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/gather.c
sum_picked:
        test    edx, edx
        jle     .L4
        mov     edx, edx
        xor     eax, eax
        lea     rcx, [rsi+rdx*4]
.L3:
        mov     edx, DWORD PTR [rsi]
        add     rsi, 4
        add     eax, DWORD PTR [rdi+rdx*4]
        cmp     rcx, rsi
        jne     .L3
        ret
.L4:
        xor     eax, eax
        ret
