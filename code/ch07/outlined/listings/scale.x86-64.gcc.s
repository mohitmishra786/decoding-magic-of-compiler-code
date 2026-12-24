# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -fopenmp -S -masm=intel c/scale.c
scale:
        sub     rsp, 24
        xor     ecx, ecx
        xor     edx, edx
        mov     DWORD PTR [rsp+12], esi
        mov     rsi, rsp
        mov     QWORD PTR [rsp], rdi
        mov     edi, OFFSET FLAT:scale._omp_fn.0
        movss   DWORD PTR [rsp+8], xmm0
        call    GOMP_parallel
        add     rsp, 24
        ret
