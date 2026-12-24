# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/multiply.c
multiply_rows:
        push    rbp
        mov     rcx, rdi
        mov     rbp, rsp
        push    r14
        lea     r14, [rdi+1048576]
        push    r13
        mov     r13, rdx
        push    r12
        mov     r12, rsi
        push    rbx
        lea     rbx, [rdx+1048576]
        and     rsp, -32
.L12:
        mov     rdi, rcx
        mov     edx, 2048
        xor     esi, esi
        call    memset
        mov     rdx, r13
        mov     rdi, r12
        mov     rcx, rax
.L16:
        vbroadcastss ymm3, DWORD PTR [rdi]
        vbroadcastss ymm2, DWORD PTR [rdi+4]
        lea     rsi, [rdx+2048]
        xor     eax, eax
.L13:
        vmulps  ymm1, ymm2, YMMWORD PTR [rsi+rax]
        vmulps  ymm0, ymm3, YMMWORD PTR [rdx+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rcx+rax]
        vaddps  ymm0, ymm0, ymm1
        vmovups YMMWORD PTR [rcx+rax], ymm0
        add     rax, 32
        cmp     rax, 2048
        jne     .L13
        add     rdx, 4096
        add     rdi, 8
        cmp     rbx, rdx
        jne     .L16
        add     rcx, 2048
        add     r12, 2048
        cmp     rcx, r14
        je      .L18
        vzeroupper
        jmp     .L12
.L18:
        vzeroupper
        lea     rsp, [rbp-32]
        pop     rbx
        pop     r12
        pop     r13
        pop     r14
        pop     rbp
        ret
