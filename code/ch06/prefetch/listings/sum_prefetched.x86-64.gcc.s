# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/gather.c
sum_prefetched:
        mov     r8d, edx
        test    edx, edx
        jle     .L11
        lea     r9d, [rdx+32]
        sub     rsi, -128
        mov     eax, 32
        xor     edx, edx
.L10:
        cmp     eax, r8d
        jge     .L9
        mov     ecx, DWORD PTR [rsi]
        prefetcht0 [rdi+rcx*4]
.L9:
        mov     ecx, DWORD PTR [rsi-128]
        add     eax, 1
        add     rsi, 4
        add     edx, DWORD PTR [rdi+rcx*4]
        cmp     eax, r9d
        jne     .L10
        mov     eax, edx
        ret
.L11:
        xor     edx, edx
        mov     eax, edx
        ret
