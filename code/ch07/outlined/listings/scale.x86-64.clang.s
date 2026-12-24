# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fopenmp -S -masm=intel c/scale.c
scale:
        sub     rsp, 24
        mov     qword ptr [rsp + 16], rdi
        movss   dword ptr [rsp + 12], xmm0
        mov     dword ptr [rsp + 8], esi
        lea     rdi, [rip + .L__unnamed_1]
        lea     rdx, [rip + scale.omp_outlined]
        lea     rcx, [rsp + 8]
        lea     r8, [rsp + 16]
        lea     r9, [rsp + 12]
        mov     esi, 3
        xor     eax, eax
        call    __kmpc_fork_call@PLT
        add     rsp, 24
        ret
.L__unnamed_1:
        .long   0
        .long   2
        .long   0
        .long   22
        .quad   .L__unnamed_3
