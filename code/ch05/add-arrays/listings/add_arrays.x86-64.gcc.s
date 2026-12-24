# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -S -masm=intel c/add.c
add_arrays:
        test    ecx, ecx
        jle     .L1
        cmp     ecx, 1
        je      .L3
        lea     rax, [rdi-4]
        mov     r8, rax
        sub     r8, rsi
        cmp     r8, 8
        jbe     .L3
        sub     rax, rdx
        cmp     rax, 8
        jbe     .L3
        lea     eax, [rcx-1]
        mov     r9d, ecx
        cmp     eax, 2
        jbe     .L8
        shr     r9d, 2
        xor     eax, eax
        mov     r8d, r9d
        sal     r8, 4
.L5:
        movups  xmm0, XMMWORD PTR [rsi+rax]
        movups  xmm2, XMMWORD PTR [rdx+rax]
        addps   xmm0, xmm2
        movups  XMMWORD PTR [rdi+rax], xmm0
        add     rax, 16
        cmp     r8, rax
        jne     .L5
        lea     eax, [0+r9*4]
        cmp     ecx, eax
        je      .L1
        sub     ecx, eax
        mov     r8d, eax
        mov     r9d, ecx
        cmp     ecx, 1
        je      .L6
.L4:
        movq    xmm1, QWORD PTR [rdx+rax*4]
        movq    xmm0, QWORD PTR [rsi+rax*4]
        addps   xmm0, xmm1
        movlps  QWORD PTR [rdi+rax*4], xmm0
        mov     eax, r9d
        and     eax, -2
        and     r9d, 1
        je      .L1
        add     r8d, eax
.L6:
        movss   xmm0, DWORD PTR [rsi+r8*4]
        addss   xmm0, DWORD PTR [rdx+r8*4]
        movss   DWORD PTR [rdi+r8*4], xmm0
        ret
.L3:
        mov     ecx, ecx
        xor     eax, eax
        sal     rcx, 2
.L7:
        movss   xmm0, DWORD PTR [rsi+rax]
        addss   xmm0, DWORD PTR [rdx+rax]
        movss   DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rax, rcx
        jne     .L7
.L1:
        ret
.L8:
        xor     eax, eax
        xor     r8d, r8d
        jmp     .L4
