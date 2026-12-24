# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/blend.c
row:
        test    rcx, rcx
        je      .LBB0_7
        cmp     rcx, 4
        jae     .LBB0_4
        xor     eax, eax
        jmp     .LBB0_3
.LBB0_4:
        mov     rax, rcx
        and     rax, -4
        xor     r8d, r8d
        movdqa  xmm0, xmmword ptr [rip + .LCPI0_0]
.LBB0_5:
        movdqu  xmm1, xmmword ptr [rsi + 4*r8]
        movdqu  xmm2, xmmword ptr [rdx + 4*r8]
        movdqa  xmm3, xmm1
        paddd   xmm3, xmm3
        paddd   xmm3, xmm1
        movdqa  xmm1, xmm2
        pslld   xmm1, 2
        paddd   xmm1, xmm2
        paddd   xmm1, xmm3
        paddd   xmm1, xmm0
        psrad   xmm1, 3
        movdqu  xmmword ptr [rdi + 4*r8], xmm1
        add     r8, 4
        cmp     rax, r8
        jne     .LBB0_5
        jmp     .LBB0_6
.LBB0_3:
        mov     r8d, dword ptr [rsi + 4*rax]
        mov     r9d, dword ptr [rdx + 4*rax]
        lea     r8d, [r8 + 2*r8]
        lea     r9d, [r9 + 4*r9]
        add     r8d, r9d
        add     r8d, 4
        sar     r8d, 3
        mov     dword ptr [rdi + 4*rax], r8d
        inc     rax
.LBB0_6:
        cmp     rcx, rax
        jne     .LBB0_3
.LBB0_7:
        ret
.LCPI0_0:
        .long   4
        .long   4
        .long   4
        .long   4
