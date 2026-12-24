# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/length.c
count_spaces:
        push    rbx
        mov     rbx, rdi
        call    strlen
        test    rax, rax
        je      .L8
        mov     rcx, rax
        lea     rax, [rax-1]
        cmp     rax, 14
        jbe     .L9
        mov     rdx, rcx
        mov     edi, 538976288
        pxor    xmm1, xmm1
        mov     rax, rbx
        and     rdx, -16
        movd    xmm5, edi
        lea     rsi, [rbx+rdx]
        pshufd  xmm5, xmm5, 0
.L4:
        movdqu  xmm0, XMMWORD PTR [rax]
        pxor    xmm3, xmm3
        add     rax, 16
        pcmpeqb xmm0, xmm5
        pcmpgtb xmm3, xmm0
        movdqa  xmm2, xmm0
        punpcklbw xmm2, xmm3
        punpckhbw xmm0, xmm3
        movdqa  xmm3, xmm2
        movdqa  xmm6, xmm2
        psraw   xmm3, 15
        punpcklwd xmm6, xmm3
        punpckhwd xmm2, xmm3
        movdqa  xmm3, xmm0
        psubd   xmm1, xmm6
        psubd   xmm1, xmm2
        movdqa  xmm2, xmm0
        psraw   xmm2, 15
        punpcklwd xmm3, xmm2
        punpckhwd xmm0, xmm2
        psubd   xmm1, xmm3
        psubd   xmm1, xmm0
        cmp     rax, rsi
        jne     .L4
        movdqa  xmm0, xmm1
        psrldq  xmm0, 8
        paddd   xmm1, xmm0
        movdqa  xmm0, xmm1
        psrldq  xmm0, 4
        paddd   xmm1, xmm0
        movd    eax, xmm1
        cmp     rdx, rcx
        je      .L1
.L6:
        cmp     BYTE PTR [rbx+rdx], 32
        jne     .L7
        add     eax, 1
.L7:
        add     rdx, 1
        cmp     rdx, rcx
        jb      .L6
.L1:
        pop     rbx
        ret
.L8:
        xor     eax, eax
        pop     rbx
        ret
.L9:
        xor     edx, edx
        xor     eax, eax
        jmp     .L6
