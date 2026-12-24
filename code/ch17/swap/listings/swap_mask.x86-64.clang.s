# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/swap.c
swap_mask:
        test    rcx, rcx
        je      .LBB0_15
        cmp     rcx, 4
        jb      .LBB0_2
        lea     rax, [rsi + 4*rcx]
        lea     r8, [rdx + 4*rcx]
        cmp     rsi, r8
        setb    r8b
        cmp     rdx, rax
        setb    al
        test    r8b, al
        je      .LBB0_5
.LBB0_2:
        xor     eax, eax
.LBB0_10:
        lea     r8, [rax + 1]
        test    cl, 1
        je      .LBB0_12
        mov     r9d, edi
        and     r9d, 1
        neg     r9d
        mov     r10d, dword ptr [rsi + 4*rax]
        mov     r11d, dword ptr [rdx + 4*rax]
        xor     r11d, r10d
        and     r11d, r9d
        xor     r10d, r11d
        mov     dword ptr [rsi + 4*rax], r10d
        xor     dword ptr [rdx + 4*rax], r11d
        mov     rax, r8
.LBB0_12:
        cmp     rcx, r8
        je      .LBB0_15
        and     edi, 1
        neg     edi
.LBB0_14:
        mov     r8d, dword ptr [rsi + 4*rax]
        mov     r9d, dword ptr [rdx + 4*rax]
        xor     r9d, r8d
        and     r9d, edi
        xor     r8d, r9d
        mov     dword ptr [rsi + 4*rax], r8d
        xor     dword ptr [rdx + 4*rax], r9d
        mov     r8d, dword ptr [rsi + 4*rax + 4]
        mov     r9d, dword ptr [rdx + 4*rax + 4]
        xor     r9d, r8d
        and     r9d, edi
        xor     r8d, r9d
        mov     dword ptr [rsi + 4*rax + 4], r8d
        xor     dword ptr [rdx + 4*rax + 4], r9d
        add     rax, 2
        cmp     rcx, rax
        jne     .LBB0_14
        jmp     .LBB0_15
.LBB0_5:
        mov     rax, rcx
        and     rax, -4
        xor     r8d, r8d
        jmp     .LBB0_7
.LBB0_6:
        xorps   xmm1, xmm2
        movups  xmmword ptr [rsi + 4*r8], xmm1
        xorps   xmm0, xmm2
        movups  xmmword ptr [rdx + 4*r8], xmm0
        add     r8, 4
        cmp     rax, r8
        je      .LBB0_9
.LBB0_7:
        movups  xmm1, xmmword ptr [rsi + 4*r8]
        movups  xmm0, xmmword ptr [rdx + 4*r8]
        xorps   xmm2, xmm2
        test    dil, 1
        je      .LBB0_6
        movaps  xmm2, xmm0
        xorps   xmm2, xmm1
        jmp     .LBB0_6
.LBB0_9:
        cmp     rcx, rax
        jne     .LBB0_10
.LBB0_15:
        ret
