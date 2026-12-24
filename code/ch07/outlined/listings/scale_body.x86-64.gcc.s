# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fopenmp -S -masm=intel c/scale.c
scale._omp_fn.0:
        push    rbp
        mov     rbp, rdi
        push    rbx
        sub     rsp, 8
        call    omp_get_num_threads
        mov     ebx, eax
        call    omp_get_thread_num
        mov     ecx, eax
        mov     eax, DWORD PTR [rbp+12]
        cdq
        idiv    ebx
        cmp     ecx, edx
        lea     esi, [rax+1]
        cmovl   eax, esi
        mov     esi, 0
        cmovl   edx, esi
        imul    ecx, eax
        movsxd  rsi, ecx
        lea     ecx, [rdx+rsi]
        lea     r8d, [rax+rcx]
        cmp     ecx, r8d
        jge     .L1
        lea     r9d, [rax-1]
        movss   xmm2, DWORD PTR [rbp+8]
        mov     rdi, QWORD PTR [rbp+0]
        cmp     r9d, 2
        jbe     .L4
        mov     r9d, eax
        movsxd  rdx, edx
        movaps  xmm1, xmm2
        shr     r9d, 2
        add     rdx, rsi
        shufps  xmm1, xmm1, 0
        mov     esi, r9d
        lea     rdx, [rdi+rdx*4]
        sal     rsi, 4
        add     rsi, rdx
.L5:
        movups  xmm0, XMMWORD PTR [rdx]
        add     rdx, 16
        mulps   xmm0, xmm1
        movups  XMMWORD PTR [rdx-16], xmm0
        cmp     rdx, rsi
        jne     .L5
        sal     r9d, 2
        cmp     eax, r9d
        je      .L1
        add     ecx, r9d
.L4:
        movsxd  rax, ecx
.L6:
        movss   xmm0, DWORD PTR [rdi+rax*4]
        mulss   xmm0, xmm2
        movss   DWORD PTR [rdi+rax*4], xmm0
        add     rax, 1
        cmp     r8d, eax
        jg      .L6
.L1:
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
