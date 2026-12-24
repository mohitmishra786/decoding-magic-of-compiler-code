# GCC 16.2.0, x86-64
# gcc -std=c17 -O3 -ffinite-math-only -fno-signed-zeros -S -masm=intel \
#   c/largest.c
largest:
        movss   xmm0, DWORD PTR [rdi]
        cmp     rsi, 1
        jbe     .L1
        lea     rax, [rsi-2]
        cmp     rax, 2
        jbe     .L5
        lea     r8, [rsi-1]
        mov     rax, rdi
        shufps  xmm0, xmm0, 0
        mov     rcx, r8
        shr     rcx, 2
        mov     rdx, rcx
        sal     rdx, 4
        add     rdx, rdi
.L4:
        movups  xmm2, XMMWORD PTR [rax+4]
        add     rax, 16
        maxps   xmm0, xmm2
        cmp     rax, rdx
        jne     .L4
        movaps  xmm1, xmm0
        sal     rcx, 2
        movhlps xmm1, xmm0
        maxps   xmm1, xmm0
        lea     rax, [rcx+1]
        movaps  xmm0, xmm1
        shufps  xmm0, xmm1, 85
        maxps   xmm0, xmm1
        cmp     r8, rcx
        je      .L1
.L3:
        lea     rdx, [rax+1]
        maxss   xmm0, DWORD PTR [rdi+rax*4]
        cmp     rdx, rsi
        jnb     .L1
        lea     rdx, [rax+2]
        maxss   xmm0, DWORD PTR [rdi+4+rax*4]
        cmp     rdx, rsi
        jnb     .L1
        maxss   xmm0, DWORD PTR [rdi+8+rax*4]
.L1:
        ret
.L5:
        mov     eax, 1
        jmp     .L3
