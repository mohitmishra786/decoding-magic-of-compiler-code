# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/recursion.c
fibonacci:
        mov     eax, edi
        cmp     edi, 1
        jbe     .L70
        sub     rsp, 136
        lea     edx, [rdi-1]
        sub     eax, 4
        mov     QWORD PTR [rsp+96], rbp
        lea     ebp, [rdi-2]
        and     edx, -2
        mov     QWORD PTR [rsp+128], r15
        mov     r15d, ebp
        sub     r15d, edx
        mov     edx, ebp
        mov     QWORD PTR [rsp+112], r13
        xor     r13d, r13d
        and     edx, -2
        sub     eax, edx
        mov     DWORD PTR [rsp+76], eax
        cmp     r15d, ebp
        je      .L73
.L59:
        mov     QWORD PTR [rsp+104], r12
        mov     DWORD PTR [rsp+28], r13d
        mov     DWORD PTR [rsp+32], ebp
        mov     QWORD PTR [rsp+88], rbx
        mov     ebx, ebp
        mov     QWORD PTR [rsp+120], r14
        xor     r14d, r14d
.L28:
        cmp     ebx, 1
        je      .L74
        mov     DWORD PTR [rsp+36], r14d
        lea     ecx, [rbx-1]
        xor     r13d, r13d
        mov     DWORD PTR [rsp+40], ebx
        mov     ebx, ecx
.L37:
        cmp     ebx, 1
        je      .L75
        mov     DWORD PTR [rsp+44], r15d
        lea     edi, [rbx-1]
        xor     r12d, r12d
        mov     DWORD PTR [rsp+48], ebx
        mov     ebp, edi
.L41:
        cmp     ebp, 1
        je      .L76
        lea     r10d, [rbp-1]
        mov     DWORD PTR [rsp+52], r13d
        xor     r14d, r14d
        mov     DWORD PTR [rsp+60], ecx
        mov     DWORD PTR [rsp+64], edi
        mov     DWORD PTR [rsp+68], ebp
        mov     DWORD PTR [rsp+72], r10d
        mov     DWORD PTR [rsp+56], r12d
        mov     r12d, r10d
.L45:
        cmp     r12d, 1
        je      .L77
        lea     eax, [r12-1]
        mov     DWORD PTR [rsp+16], r14d
        mov     DWORD PTR [rsp+20], r12d
        mov     r13d, eax
        mov     DWORD PTR [rsp+24], eax
        mov     ebx, r13d
        xor     eax, eax
.L49:
        cmp     ebx, 1
        je      .L78
        lea     edx, [rbx-1]
        mov     DWORD PTR [rsp+8], ebx
        mov     DWORD PTR [rsp+12], edx
        mov     r13d, edx
        mov     DWORD PTR [rsp+4], eax
        xor     eax, eax
.L53:
        cmp     r13d, 1
        je      .L79
        lea     ebp, [r13-1]
        mov     DWORD PTR [rsp], eax
        xor     ebx, ebx
        lea     r14d, [r13-1]
        mov     r15d, r13d
        cmp     ebp, 1
        je      .L80
.L61:
        mov     r12d, ebp
        xor     r13d, r13d
.L54:
        lea     edi, [r12-1]
        sub     r12d, 2
        call    fibonacci
        add     r13d, eax
        cmp     r12d, 1
        ja      .L54
        lea     edi, [rbp-2]
        lea     esi, [rbx-2+rbp]
        and     edi, -2
        sub     esi, edi
        lea     ebx, [rsi+r13]
        cmp     ebp, 2
        je      .L56
        sub     ebp, 2
        cmp     ebp, 1
        jne     .L61
.L80:
        mov     eax, DWORD PTR [rsp]
        mov     r13d, r15d
        mov     r15d, r14d
        lea     r14d, [rbx+1]
.L55:
        add     eax, r14d
        sub     r13d, 2
        cmp     r15d, 1
        jne     .L53
        mov     r15d, eax
        mov     eax, DWORD PTR [rsp+4]
        mov     ebx, DWORD PTR [rsp+8]
        mov     edx, DWORD PTR [rsp+12]
        add     eax, 1
        jmp     .L51
.L79:
        lea     r15d, [rax+1]
        mov     ebx, DWORD PTR [rsp+8]
        mov     eax, DWORD PTR [rsp+4]
        mov     edx, DWORD PTR [rsp+12]
.L51:
        add     eax, r15d
        sub     ebx, 2
        cmp     edx, 1
        jne     .L49
        mov     r14d, DWORD PTR [rsp+16]
        mov     ebx, eax
        mov     r12d, DWORD PTR [rsp+20]
        mov     eax, DWORD PTR [rsp+24]
        add     r14d, 1
        jmp     .L47
.L78:
        lea     ebx, [rax+1]
        mov     r14d, DWORD PTR [rsp+16]
        mov     r12d, DWORD PTR [rsp+20]
        mov     eax, DWORD PTR [rsp+24]
.L47:
        add     r14d, ebx
        sub     r12d, 2
        cmp     eax, 1
        jne     .L45
        mov     r12d, DWORD PTR [rsp+56]
        mov     r13d, DWORD PTR [rsp+52]
        mov     ecx, DWORD PTR [rsp+60]
        mov     edi, DWORD PTR [rsp+64]
        mov     ebp, DWORD PTR [rsp+68]
        mov     r10d, DWORD PTR [rsp+72]
        add     r12d, 1
.L43:
        add     r12d, r14d
        sub     ebp, 2
        cmp     r10d, 1
        jne     .L41
        mov     r15d, DWORD PTR [rsp+44]
        mov     ebx, DWORD PTR [rsp+48]
        add     r13d, 1
        jmp     .L39
.L77:
        mov     r13d, DWORD PTR [rsp+52]
        mov     r12d, DWORD PTR [rsp+56]
        add     r14d, 1
        mov     ecx, DWORD PTR [rsp+60]
        mov     edi, DWORD PTR [rsp+64]
        mov     ebp, DWORD PTR [rsp+68]
        mov     r10d, DWORD PTR [rsp+72]
        jmp     .L43
.L76:
        mov     r15d, DWORD PTR [rsp+44]
        mov     ebx, DWORD PTR [rsp+48]
        add     r12d, 1
.L39:
        add     r13d, r12d
        sub     ebx, 2
        cmp     edi, 1
        jne     .L37
        mov     r14d, DWORD PTR [rsp+36]
        mov     ebx, DWORD PTR [rsp+40]
        add     r14d, 1
        jmp     .L35
.L75:
        mov     r14d, DWORD PTR [rsp+36]
        mov     ebx, DWORD PTR [rsp+40]
        add     r13d, 1
.L35:
        add     r14d, r13d
        sub     ebx, 2
        cmp     ecx, 1
        jne     .L28
        mov     r13d, DWORD PTR [rsp+28]
        mov     ebp, DWORD PTR [rsp+32]
        add     r13d, 1
        lea     eax, [rbp-2]
        add     r13d, r14d
        cmp     DWORD PTR [rsp+76], eax
        jne     .L60
.L81:
        mov     rbx, QWORD PTR [rsp+88]
        mov     r12, QWORD PTR [rsp+104]
        lea     eax, [r13+0+rbp]
        mov     r14, QWORD PTR [rsp+120]
        jmp     .L62
.L74:
        mov     r13d, DWORD PTR [rsp+28]
        mov     ebp, DWORD PTR [rsp+32]
        add     r14d, 1
        add     r13d, r14d
        lea     eax, [rbp-2]
        cmp     DWORD PTR [rsp+76], eax
        je      .L81
.L60:
        mov     ebp, eax
        mov     rbx, QWORD PTR [rsp+88]
        mov     r12, QWORD PTR [rsp+104]
        mov     r14, QWORD PTR [rsp+120]
        cmp     r15d, ebp
        jne     .L59
.L73:
        lea     eax, [r13+1+r15]
.L62:
        mov     rbp, QWORD PTR [rsp+96]
        mov     r13, QWORD PTR [rsp+112]
        mov     r15, QWORD PTR [rsp+128]
        add     rsp, 136
        ret
.L70:
        ret
.L56:
        mov     eax, DWORD PTR [rsp]
        mov     r13d, r15d
        mov     r15d, r14d
        mov     r14d, ebx
        add     eax, 1
        jmp     .L55
