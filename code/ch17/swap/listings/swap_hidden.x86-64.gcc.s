# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swap.c
swap_hidden:
        and     edi, 1
        mov     r8, rsi
        mov     r9, rcx
        mov     rsi, rdx
        neg     edi
        test    rcx, rcx
        je      .L9
        xor     eax, eax
.L11:
        mov     ecx, DWORD PTR [r8+rax*4]
        mov     edx, DWORD PTR [rsi+rax*4]
        xor     edx, ecx
        and     edx, edi
        xor     ecx, edx
        mov     DWORD PTR [r8+rax*4], ecx
        xor     DWORD PTR [rsi+rax*4], edx
        add     rax, 1
        cmp     r9, rax
        jne     .L11
.L9:
        ret
