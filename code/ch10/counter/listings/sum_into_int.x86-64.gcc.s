# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counter.c
sum_into_int:
        test    edx, edx
        jle     .L1
        mov     edx, edx
        mov     eax, DWORD PTR [rdi]
        lea     rcx, [rsi+rdx*4]
.L3:
        mov     r8d, DWORD PTR [rsi]
        xor     edx, edx
        test    r8d, r8d
        setg    dl
        add     rsi, 4
        add     eax, edx
        mov     DWORD PTR [rdi], eax
        cmp     rcx, rsi
        jne     .L3
.L1:
        ret
