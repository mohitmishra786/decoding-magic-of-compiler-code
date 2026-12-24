# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/multiply.c
multiply_update:
        push    rbp
        mov     r11, rdx
        xor     r10d, r10d
        mov     rbp, rsp
        sub     rsp, 16
        mov     QWORD PTR [rbp-16], rbx
        mov     rbx, rsi
        mov     rsi, rdi
.L32:
        mov     r8, r10
        mov     rdi, r11
        lea     rcx, [r11+1048576]
        sal     r8, 11
        lea     r9, [rsi+2048]
        add     r8, rbx
.L36:
        vmovups ymm1, YMMWORD PTR [rsi]
        mov     rdx, r8
        mov     rax, rdi
.L33:
        vbroadcastss ymm0, DWORD PTR [rdx]
        vmulps  ymm0, ymm0, YMMWORD PTR [rax]
        add     rax, 2048
        add     rdx, 4
        vaddps  ymm1, ymm1, ymm0
        cmp     rcx, rax
        jne     .L33
        vmovups YMMWORD PTR [rsi], ymm1
        add     rsi, 32
        add     rdi, 32
        add     rcx, 32
        cmp     rsi, r9
        jne     .L36
        add     r10, 1
        cmp     r10, 512
        jne     .L32
        vzeroupper
        mov     rbx, QWORD PTR [rbp-16]
        leave
        ret
