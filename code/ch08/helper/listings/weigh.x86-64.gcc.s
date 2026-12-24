# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/helper.c
weigh:
        test    esi, esi
        jle     .L21
        push    rbp
        mov     ebp, esi
        push    rbx
        mov     rbx, rdi
        mov     edi, edx
        sub     rsp, 8
        call    weight
        mov     esi, ebp
        mov     rdi, rbx
        mov     r8d, eax
        lea     rcx, [rbx+rsi*4]
        xor     eax, eax
.L20:
        mov     edx, DWORD PTR [rdi]
        add     rdi, 4
        imul    edx, r8d
        add     eax, edx
        cmp     rdi, rcx
        jne     .L20
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
.L21:
        xor     eax, eax
        ret
