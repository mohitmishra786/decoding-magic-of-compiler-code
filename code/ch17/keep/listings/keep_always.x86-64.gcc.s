# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/keep.c
keep_always:
        test    rdx, rdx
        je      .L11
        lea     rcx, [rsi+rdx*4]
        xor     eax, eax
.L10:
        mov     edx, DWORD PTR [rsi]
        test    edx, edx
        mov     DWORD PTR [rdi+rax*4], edx
        setg    dl
        add     rsi, 4
        movzx   edx, dl
        add     rax, rdx
        cmp     rcx, rsi
        jne     .L10
        ret
.L11:
        xor     eax, eax
        ret
