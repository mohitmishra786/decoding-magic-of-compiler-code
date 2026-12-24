# GCC 16.2.0, x86-64
# gcc -std=c17 -Os -S -masm=intel c/levels.c
add_to:
        xor     eax, eax
.L2:
        cmp     edx, eax
        jle     .L5
        mov     ecx, DWORD PTR [rsi+rax*4]
        add     DWORD PTR [rdi+rax*4], ecx
        inc     rax
        jmp     .L2
.L5:
        ret
