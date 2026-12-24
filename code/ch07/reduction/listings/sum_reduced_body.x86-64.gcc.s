# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fopenmp -S -masm=intel c/sum.c
sum_reduced._omp_fn.0:
        push    rbp
        push    rbx
        mov     rbx, rdi
        sub     rsp, 8
        call    omp_get_num_threads
        mov     ebp, eax
        call    omp_get_thread_num
        mov     ecx, eax
        mov     eax, DWORD PTR [rbx+8]
        cdq
        idiv    ebp
        cmp     ecx, edx
        lea     esi, [rax+1]
        cmovl   eax, esi
        mov     esi, 0
        cmovl   edx, esi
        imul    ecx, eax
        add     edx, ecx
        xor     ecx, ecx
        lea     esi, [rax+rdx]
        cmp     edx, esi
        jge     .L11
        mov     rdi, QWORD PTR [rbx]
        movsxd  rsi, edx
        mov     eax, eax
        add     rax, rsi
        lea     rdx, [rdi+rsi*4]
        lea     rax, [rdi+rax*4]
.L12:
        add     ecx, DWORD PTR [rdx]
        add     rdx, 4
        cmp     rdx, rax
        jne     .L12
.L11:
        lock    add	DWORD PTR [rbx+12], ecx
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
