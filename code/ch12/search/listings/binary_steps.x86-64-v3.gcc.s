# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
binary_steps:
        mov     r9, rdi
        xor     eax, eax
        mov     edi, edx
        test    esi, esi
        jle     .L56
        mov     rcx, r9
        cmp     esi, 1
        je      .L61
        xor     r8d, r8d
.L59:
        mov     eax, esi
        sar     eax
        mov     edx, eax
        cmp     DWORD PTR [rcx-4+rdx*4], edi
        mov     edx, r8d
        cmovl   edx, eax
        sub     esi, eax
        lea     rcx, [rcx+rdx*4]
        cmp     esi, 1
        jg      .L59
        mov     rdx, rcx
        sub     rdx, r9
        sar     rdx, 2
.L58:
        xor     eax, eax
        cmp     DWORD PTR [rcx], edi
        setl    al
        add     eax, edx
.L56:
        ret
.L61:
        xor     edx, edx
        jmp     .L58
