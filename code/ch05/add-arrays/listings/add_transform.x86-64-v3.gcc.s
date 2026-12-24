# GCC 16.2.0, x86-64-v3
# g++ -std=c++20 -O3 -march=x86-64-v3 -S -masm=intel cpp/add.cc
add_transform:
        movsxd  rcx, ecx
        sal     rcx, 2
        lea     r10, [rsi+rcx]
        cmp     r10, rsi
        je      .L23
        mov     r8, rdx
        lea     rdx, [rcx-4]
        cmp     rdx, 8
        jbe     .L10
        lea     rax, [rdi-4]
        mov     r9, rax
        sub     r9, rsi
        cmp     r9, 24
        jbe     .L10
        sub     rax, r8
        cmp     rax, 24
        jbe     .L10
        push    rbp
        mov     r9, rdx
        shr     r9, 2
        mov     rbp, rsp
        push    rbx
        cmp     rdx, 24
        jbe     .L4
        lea     r11, [r9+1]
        xor     eax, eax
        mov     rcx, r11
        shr     rcx, 3
        mov     rdx, rcx
        sal     rdx, 5
.L5:
        vmovups ymm0, YMMWORD PTR [r8+rax]
        vaddps  ymm0, ymm0, YMMWORD PTR [rsi+rax]
        vmovups YMMWORD PTR [rdi+rax], ymm0
        add     rax, 32
        cmp     rdx, rax
        jne     .L5
        lea     rax, [0+rcx*8]
        cmp     r11, rax
        je      .L19
        sub     r9, rax
        lea     rcx, [rsi+rdx]
        lea     rbx, [r8+rdx]
        add     rdx, rdi
        cmp     r9, 2
        jbe     .L20
        add     r9, 1
        vzeroupper
.L8:
        vmovups xmm0, XMMWORD PTR [r8+rax*4]
        vaddps  xmm0, xmm0, XMMWORD PTR [rsi+rax*4]
        mov     r11, r9
        shr     r11, 2
        and     r9d, 3
        vmovups XMMWORD PTR [rdi+rax*4], xmm0
        je      .L21
        mov     rax, r11
        sal     rax, 4
        add     rcx, rax
        add     rbx, rax
        add     rdx, rax
.L6:
        vmovss  xmm0, DWORD PTR [rcx]
        vaddss  xmm0, xmm0, DWORD PTR [rbx]
        lea     rax, [rcx+4]
        vmovss  DWORD PTR [rdx], xmm0
        cmp     r10, rax
        je      .L21
        vmovss  xmm0, DWORD PTR [rcx+4]
        vaddss  xmm0, xmm0, DWORD PTR [rbx+4]
        lea     rax, [rcx+8]
        vmovss  DWORD PTR [rdx+4], xmm0
        cmp     r10, rax
        je      .L21
        vmovss  xmm0, DWORD PTR [rcx+8]
        vaddss  xmm0, xmm0, DWORD PTR [rbx+8]
        vmovss  DWORD PTR [rdx+8], xmm0
.L21:
        mov     rbx, QWORD PTR [rbp-8]
        leave
        ret
.L20:
        vzeroupper
        jmp     .L6
.L10:
        xor     eax, eax
.L7:
        vmovss  xmm0, DWORD PTR [rsi+rax]
        vaddss  xmm0, xmm0, DWORD PTR [r8+rax]
        vmovss  DWORD PTR [rdi+rax], xmm0
        add     rax, 4
        cmp     rcx, rax
        jne     .L7
        ret
.L19:
        vzeroupper
        jmp     .L21
.L4:
        add     r9, 1
        mov     rdx, rdi
        mov     rbx, r8
        mov     rcx, rsi
        xor     eax, eax
        jmp     .L8
.L23:
        ret
