# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/search.c
binary_branch:
        mov     r8, rdi
        mov     edi, edx
        xor     edx, edx
        jmp     .L17
.L18:
        mov     eax, esi
        sub     eax, edx
        sar     eax
        add     eax, edx
        movsxd  rcx, eax
        cmp     DWORD PTR [r8+rcx*4], edi
        jl      .L20
        mov     esi, eax
.L17:
        cmp     esi, edx
        jg      .L18
        mov     eax, edx
        ret
.L20:
        lea     edx, [rax+1]
        jmp     .L17
