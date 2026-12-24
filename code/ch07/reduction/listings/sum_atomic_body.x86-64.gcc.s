# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fopenmp -S -masm=intel c/sum.c
sum_atomic._omp_fn.0:
        push    rbp
        push    rbx
        mov     rbx, rdi
        sub     rsp, 8
        call    omp_get_num_threads
        mov     ebp, eax
        call    omp_get_thread_num
        mov     ecx, eax
        mov     eax, DWORD PTR [rbx+16]
        cdq
        idiv    ebp
        cmp     ecx, edx
        lea     esi, [rax+1]
        cmovl   eax, esi
        mov     esi, 0
        cmovl   edx, esi
        imul    ecx, eax
        add     edx, ecx
        lea     ecx, [rax+rdx]
        cmp     edx, ecx
        jge     .L17
        mov     rsi, QWORD PTR [rbx]
        movsxd  rcx, edx
        mov     eax, eax
        add     rax, rcx
        lea     rdx, [rsi+rcx*4]
        lea     rsi, [rsi+rax*4]
.L20:
        mov     rax, QWORD PTR [rbx+8]
        mov     ecx, DWORD PTR [rdx]
        lock    add	DWORD PTR [rax], ecx
        add     rdx, 4
        cmp     rdx, rsi
        jne     .L20
.L17:
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
