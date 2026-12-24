# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/gather.c
follow:
        mov     eax, esi
        mov     ecx, edx
        test    edx, edx
        jle     .L14
        xor     edx, edx
.L15:
        add     edx, 1
        mov     eax, DWORD PTR [rdi+rax*4]
        cmp     ecx, edx
        jne     .L15
.L14:
        ret
