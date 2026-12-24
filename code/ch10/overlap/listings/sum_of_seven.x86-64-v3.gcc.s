# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/saxpy.c
sum_of_seven:
        test    esi, esi
        jle     .L41
        push    rbp
        mov     rax, rdi
        mov     rbp, rsp
        sub     rsp, 40
        mov     rdx, QWORD PTR [rdi+8]
        mov     rcx, QWORD PTR [rdi+16]
        mov     r8, QWORD PTR [rax+40]
        mov     r9, QWORD PTR [rax+48]
        mov     QWORD PTR [rbp-32], r12
        mov     r12d, esi
        mov     r11, QWORD PTR [rax+56]
        mov     rsi, QWORD PTR [rdi+24]
        mov     QWORD PTR [rbp-24], r13
        lea     r13d, [r12-1]
        mov     rdi, QWORD PTR [rdi+32]
        mov     r10, QWORD PTR [rax]
        mov     QWORD PTR [rbp-40], rbx
        mov     ebx, r12d
        cmp     r13d, 2
        jbe     .L23
        lea     rax, [r10-4]
        mov     QWORD PTR [rbp-8], r15
        lea     r15, [r10-4]
        sub     rax, rcx
        cmp     rax, 24
        seta    al
        sub     r15, rdx
        cmp     r15, 24
        seta    r15b
        and     eax, r15d
        lea     r15, [r10-4]
        sub     r15, rsi
        cmp     r15, 24
        seta    r15b
        and     eax, r15d
        lea     r15, [r10-4]
        sub     r15, rdi
        cmp     r15, 24
        seta    r15b
        and     eax, r15d
        lea     r15, [r10-4]
        sub     r15, r8
        cmp     r15, 24
        seta    r15b
        and     eax, r15d
        lea     r15, [r10-4]
        sub     r15, r9
        cmp     r15, 24
        seta    r15b
        test    al, r15b
        je      .L45
        lea     rax, [r10-4]
        sub     rax, r11
        cmp     rax, 24
        jbe     .L45
        cmp     r13d, 6
        jbe     .L28
        shr     ebx, 3
        xor     eax, eax
        mov     r13d, ebx
        sal     r13, 5
.L25:
        vmovups ymm0, YMMWORD PTR [rcx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rdi+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [r8+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [r9+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [r11+rax]
        vmovups YMMWORD PTR [r10+rax], ymm0
        add     rax, 32
        cmp     rax, r13
        jne     .L25
        lea     eax, [0+rbx*8]
        cmp     r12d, eax
        je      .L37
        mov     ebx, r12d
        mov     QWORD PTR [rbp-16], r14
        mov     r13d, eax
        sub     ebx, eax
        lea     r14d, [rbx-1]
        cmp     r14d, 2
        jbe     .L49
        vzeroupper
        mov     r14, QWORD PTR [rbp-16]
.L24:
        vmovups xmm0, XMMWORD PTR [rcx+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rdx+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rsi+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rdi+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [r8+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [r9+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [r11+rax*4]
        vmovups XMMWORD PTR [r10+rax*4], xmm0
        mov     eax, ebx
        and     eax, -4
        and     ebx, 3
        je      .L48
        add     r13d, eax
.L26:
        mov     eax, r13d
        lea     ebx, [r13+1]
        vmovss  xmm0, DWORD PTR [rdx+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rcx+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rsi+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r9+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r11+rax*4]
        vmovss  DWORD PTR [r10+rax*4], xmm0
        cmp     r12d, ebx
        jle     .L48
        vmovss  xmm0, DWORD PTR [rdx+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rcx+4+rax*4]
        add     r13d, 2
        vaddss  xmm0, xmm0, DWORD PTR [rsi+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r8+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r9+4+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r11+4+rax*4]
        vmovss  DWORD PTR [r10+4+rax*4], xmm0
        cmp     r12d, r13d
        jle     .L48
        vmovss  xmm0, DWORD PTR [rdx+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rcx+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rsi+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r8+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r9+8+rax*4]
        vaddss  xmm0, xmm0, DWORD PTR [r11+8+rax*4]
        mov     r15, QWORD PTR [rbp-8]
        vmovss  DWORD PTR [r10+8+rax*4], xmm0
.L39:
        mov     rbx, QWORD PTR [rbp-40]
        mov     r12, QWORD PTR [rbp-32]
        mov     r13, QWORD PTR [rbp-24]
        leave
        ret
.L48:
        mov     r15, QWORD PTR [rbp-8]
        mov     rbx, QWORD PTR [rbp-40]
        mov     r12, QWORD PTR [rbp-32]
        mov     r13, QWORD PTR [rbp-24]
        leave
        ret
.L49:
        vzeroupper
        mov     r14, QWORD PTR [rbp-16]
        jmp     .L26
.L45:
        mov     r15, QWORD PTR [rbp-8]
.L23:
        mov     ebx, r12d
        xor     eax, eax
        sal     rbx, 2
.L27:
        vmovss  xmm0, DWORD PTR [rdx+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rcx+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rsi+rax]
        vaddss  xmm0, xmm0, DWORD PTR [rdi+rax]
        vaddss  xmm0, xmm0, DWORD PTR [r8+rax]
        vaddss  xmm0, xmm0, DWORD PTR [r9+rax]
        vaddss  xmm0, xmm0, DWORD PTR [r11+rax]
        vmovss  DWORD PTR [r10+rax], xmm0
        add     rax, 4
        cmp     rbx, rax
        jne     .L27
        mov     rbx, QWORD PTR [rbp-40]
        mov     r12, QWORD PTR [rbp-32]
        mov     r13, QWORD PTR [rbp-24]
        leave
        ret
.L41:
        ret
.L37:
        vzeroupper
        mov     r15, QWORD PTR [rbp-8]
        jmp     .L39
.L28:
        xor     eax, eax
        xor     r13d, r13d
        jmp     .L24
