# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -ftree-parallelize-loops=4 -S -masm=intel c/alone.c
halve:
        test    edx, edx
        jle     .L11
        lea     eax, [rdx-1]
        cmp     eax, 398
        jbe     .L3
        sub     rsp, 40
        xor     ecx, ecx
        mov     DWORD PTR [rsp+16], edx
        mov     edx, 4
        mov     QWORD PTR [rsp+8], rsi
        mov     rsi, rsp
        mov     QWORD PTR [rsp], rdi
        mov     edi, OFFSET FLAT:halve._loopfn.0
        call    GOMP_parallel
        add     rsp, 40
        ret
.L11:
        ret
.L3:
        cmp     eax, 2
        jbe     .L7
        mov     ecx, edx
        movss   xmm1, DWORD PTR .LC1[rip]
        xor     eax, eax
        shr     ecx, 2
        mov     r8d, ecx
        shufps  xmm1, xmm1, 0
        sal     r8, 4
.L5:
        movups  xmm0, XMMWORD PTR [rsi+rax]
        mulps   xmm0, xmm1
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     rax, r8
        jne     .L5
        lea     eax, [0+rcx*4]
        cmp     eax, edx
        je      .L11
.L6:
        movss   xmm0, DWORD PTR .LC1[rip]
        mulss   xmm0, DWORD PTR [rsi+rax*4]
        movss   DWORD PTR [rdi+rax*4], xmm0
        add     rax, 1
        cmp     edx, eax
        jg      .L6
        ret
.L7:
        xor     eax, eax
        jmp     .L6
.LC1:
        .long   1056964608
