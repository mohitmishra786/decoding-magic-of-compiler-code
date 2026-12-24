# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -fopenmp -S -masm=intel c/scale.c
scale_serial:
        test    esi, esi
        jle     .LBB0_7
        mov     eax, esi
        cmp     esi, 8
        jae     .LBB0_3
        xor     ecx, ecx
        jmp     .LBB0_6
.LBB0_3:
        mov     ecx, eax
        and     ecx, 2147483640
        movaps  xmm1, xmm0
        shufps  xmm1, xmm0, 0
        mov     edx, eax
        shr     edx, 3
        and     edx, 268435455
        shl     rdx, 5
        xor     esi, esi
.LBB0_4:
        movups  xmm2, xmmword ptr [rdi + rsi]
        movups  xmm3, xmmword ptr [rdi + rsi + 16]
        mulps   xmm2, xmm1
        mulps   xmm3, xmm1
        movups  xmmword ptr [rdi + rsi], xmm2
        movups  xmmword ptr [rdi + rsi + 16], xmm3
        add     rsi, 32
        cmp     rdx, rsi
        jne     .LBB0_4
        cmp     ecx, eax
        je      .LBB0_7
.LBB0_6:
        movss   xmm1, dword ptr [rdi + 4*rcx]
        mulss   xmm1, xmm0
        movss   dword ptr [rdi + 4*rcx], xmm1
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_6
.LBB0_7:
        ret
