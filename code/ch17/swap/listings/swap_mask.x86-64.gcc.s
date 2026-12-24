# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/swap.c
swap_mask:
        mov     r8, rsi
        mov     r10, rcx
        mov     rsi, rdx
        test    rcx, rcx
        je      .L1
        and     edi, 1
        xor     eax, eax
        mov     r11d, edi
        neg     r11d
.L3:
        mov     edx, DWORD PTR [r8+rax*4]
        mov     ecx, DWORD PTR [rsi+rax*4]
        test    dil, dil
        mov     r9d, edx
        cmovne  r9d, ecx
        xor     edx, ecx
        and     edx, r11d
        mov     DWORD PTR [r8+rax*4], r9d
        xor     DWORD PTR [rsi+rax*4], edx
        add     rax, 1
        cmp     r10, rax
        jne     .L3
.L1:
        ret
