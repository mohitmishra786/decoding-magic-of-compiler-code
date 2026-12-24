# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/search.c
binary_branch:
        mov     r8, rdi
        mov     edi, edx
        xor     edx, edx
        jmp     .L52
.L53:
        mov     eax, esi
        sub     eax, edx
        sar     eax
        add     eax, edx
        movsxd  rcx, eax
        cmp     DWORD PTR [r8+rcx*4], edi
        jl      .L55
        mov     esi, eax
.L52:
        cmp     esi, edx
        jg      .L53
        mov     eax, edx
        ret
.L55:
        lea     edx, [rax+1]
        jmp     .L52
