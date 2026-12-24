# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/counter.c
sum_into_float:
        test    edx, edx
        jle     .L6
        mov     edx, edx
        movss   xmm1, DWORD PTR [rdi]
        lea     rax, [rsi+rdx*4]
.L9:
        mov     edx, DWORD PTR [rsi]
        pxor    xmm0, xmm0
        test    edx, edx
        jle     .L8
        movss   xmm0, DWORD PTR .LC1[rip]
.L8:
        add     rsi, 4
        addss   xmm1, xmm0
        cmp     rax, rsi
        jne     .L9
        movss   DWORD PTR [rdi], xmm1
.L6:
        ret
.LC1:
        .long   1065353216
