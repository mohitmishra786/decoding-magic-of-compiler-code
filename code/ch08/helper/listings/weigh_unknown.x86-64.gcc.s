# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/helper.c
weigh_unknown:
        sub     rsp, 40
        mov     QWORD PTR [rsp+24], r13
        test    esi, esi
        jle     .L30
        mov     QWORD PTR [rsp+8], rbp
        mov     esi, esi
        xor     r13d, r13d
        mov     QWORD PTR [rsp], rbx
        mov     rbx, rdi
        mov     QWORD PTR [rsp+16], r12
        mov     r12d, edx
        mov     QWORD PTR [rsp+32], r14
        lea     r14, [rdi+rsi*4]
.L29:
        mov     ebp, DWORD PTR [rbx]
        mov     edi, r12d
        add     rbx, 4
        call    weight_unknown
        imul    ebp, eax
        add     r13d, ebp
        cmp     rbx, r14
        jne     .L29
        mov     eax, r13d
        mov     rbx, QWORD PTR [rsp]
        mov     rbp, QWORD PTR [rsp+8]
        mov     r12, QWORD PTR [rsp+16]
        mov     r14, QWORD PTR [rsp+32]
        mov     r13, QWORD PTR [rsp+24]
        add     rsp, 40
        ret
.L30:
        xor     r13d, r13d
        mov     eax, r13d
        mov     r13, QWORD PTR [rsp+24]
        add     rsp, 40
        ret
