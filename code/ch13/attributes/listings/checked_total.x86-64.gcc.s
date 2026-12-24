# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/attributes.c
checked_total:
        sub     rsp, 40
        mov     QWORD PTR [rsp+16], rbp
        test    esi, esi
        jle     .L18
        mov     QWORD PTR [rsp+8], rbx
        xor     ebp, ebp
        xor     ebx, ebx
        mov     QWORD PTR [rsp+24], r12
        mov     r12d, esi
        mov     QWORD PTR [rsp+32], r13
        mov     r13, rdi
        jmp     .L17
.L16:
        add     rbx, 1
        add     ebp, eax
        cmp     r12, rbx
        je      .L21
.L17:
        mov     eax, DWORD PTR [r13+0+rbx*4]
        test    eax, eax
        jns     .L16
        mov     edi, ebx
        call    report
        mov     eax, DWORD PTR [r13+0+rbx*4]
        add     rbx, 1
        add     ebp, eax
        cmp     r12, rbx
        jne     .L17
.L21:
        mov     eax, ebp
        mov     rbx, QWORD PTR [rsp+8]
        mov     r12, QWORD PTR [rsp+24]
        mov     r13, QWORD PTR [rsp+32]
        mov     rbp, QWORD PTR [rsp+16]
        add     rsp, 40
        ret
.L18:
        xor     ebp, ebp
        mov     eax, ebp
        mov     rbp, QWORD PTR [rsp+16]
        add     rsp, 40
        ret
