# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/blend.c
row_apart:
        test    rcx, rcx
        je      .L23
        push    r14
        mov     r14, rdx
        push    r13
        mov     r13, rsi
        push    r12
        mov     r12, rdi
        push    rbp
        mov     rbp, rcx
        push    rbx
        xor     ebx, ebx
.L17:
        mov     esi, DWORD PTR [r14+rbx*4]
        mov     edi, DWORD PTR [r13+0+rbx*4]
        call    blend_apart
        mov     DWORD PTR [r12+rbx*4], eax
        add     rbx, 1
        cmp     rbp, rbx
        jne     .L17
        pop     rbx
        pop     rbp
        pop     r12
        pop     r13
        pop     r14
        ret
.L23:
        ret
