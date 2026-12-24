# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/particles.c
move_structs:
        test    esi, esi
        jle     .L10
        push    rbp
        lea     eax, [rsi-1]
        vmovaps xmm1, xmm0
        mov     rbp, rsp
        and     rsp, -32
        cmp     eax, 6
        jbe     .L5
        mov     ecx, esi
        vbroadcastss ymm6, xmm0
        vmovdqa ymm9, YMMWORD PTR .LC0[rip]
        vmovdqa ymm8, YMMWORD PTR .LC1[rip]
        shr     ecx, 3
        vmovaps YMMWORD PTR [rsp-32], ymm6
        vmovdqa ymm7, YMMWORD PTR .LC2[rip]
        mov     rax, rdi
        mov     edx, ecx
        vmovdqa ymm6, YMMWORD PTR .LC3[rip]
        sal     rdx, 8
        add     rdx, rdi
.L4:
        vmovups ymm14, YMMWORD PTR [rax]
        vmovups ymm10, YMMWORD PTR [rax+32]
        add     rax, 256
        vmovups ymm13, YMMWORD PTR [rax-192]
        vmovups ymm3, YMMWORD PTR [rax-160]
        vpermd  ymm4, ymm9, ymm14
        vpermd  ymm0, ymm8, ymm10
        vmovups ymm12, YMMWORD PTR [rax-128]
        vmovups ymm5, YMMWORD PTR [rax-96]
        vpermd  ymm11, ymm9, ymm13
        vblendps ymm0, ymm0, ymm4, 15
        vpermd  ymm4, ymm8, ymm3
        vmovups xmm2, XMMWORD PTR [rax-32]
        vblendps ymm4, ymm4, ymm11, 15
        vpermd  ymm0, ymm9, ymm0
        vpermd  ymm15, ymm9, YMMWORD PTR [rax-64]
        vpermd  ymm4, ymm8, ymm4
        vpermd  ymm11, ymm8, ymm5
        vpermd  ymm14, ymm7, ymm14
        vblendps ymm4, ymm4, ymm0, 15
        vpermd  ymm0, ymm9, ymm12
        vpermd  ymm10, ymm6, ymm10
        vblendps ymm11, ymm11, ymm0, 15
        vpermd  ymm0, ymm8, ymm2
        vpermd  ymm4, ymm7, ymm4
        vblendps ymm0, ymm0, ymm15, 15
        vpermd  ymm11, ymm9, ymm11
        vpermd  ymm13, ymm7, ymm13
        vpermd  ymm0, ymm8, ymm0
        vpermd  ymm3, ymm6, ymm3
        vpermd  ymm12, ymm7, ymm12
        vblendps ymm0, ymm0, ymm11, 15
        vpermd  ymm5, ymm6, ymm5
        vpermd  ymm2, ymm6, ymm2
        vpermd  ymm0, ymm6, ymm0
        vblendps ymm10, ymm10, ymm14, 15
        vblendps ymm3, ymm3, ymm13, 15
        vblendps ymm0, ymm0, ymm4, 15
        vpermd  ymm4, ymm7, YMMWORD PTR [rax-64]
        vblendps ymm5, ymm5, ymm12, 15
        vmulps  ymm0, ymm0, YMMWORD PTR [rsp-32]
        vpermd  ymm10, ymm7, ymm10
        vpermd  ymm3, ymm6, ymm3
        vblendps ymm2, ymm2, ymm4, 15
        vpermd  ymm5, ymm7, ymm5
        vblendps ymm3, ymm3, ymm10, 15
        vpermd  ymm2, ymm6, ymm2
        vpermd  ymm3, ymm7, ymm3
        vblendps ymm2, ymm2, ymm5, 15
        vpermd  ymm2, ymm6, ymm2
        vblendps ymm2, ymm2, ymm3, 15
        vaddps  ymm0, ymm0, ymm2
        vmovss  DWORD PTR [rax-256], xmm0
        vextractps DWORD PTR [rax-224], xmm0, 1
        vextractps DWORD PTR [rax-192], xmm0, 2
        vextractps DWORD PTR [rax-160], xmm0, 3
        vextractf128 xmm0, ymm0, 0x1
        vmovss  DWORD PTR [rax-128], xmm0
        vextractps DWORD PTR [rax-96], xmm0, 1
        vextractps DWORD PTR [rax-64], xmm0, 2
        vextractps DWORD PTR [rax-32], xmm0, 3
        cmp     rax, rdx
        jne     .L4
        lea     eax, [0+rcx*8]
        cmp     esi, eax
        je      .L7
        vzeroupper
.L3:
        mov     edx, eax
        sal     rdx, 5
        lea     rcx, [rdi+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        lea     ecx, [rax+1]
        cmp     esi, ecx
        jle     .L8
        lea     rcx, [rdi+32+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        lea     ecx, [rax+2]
        cmp     esi, ecx
        jle     .L8
        lea     rcx, [rdi+64+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        lea     ecx, [rax+3]
        cmp     esi, ecx
        jle     .L8
        lea     rcx, [rdi+96+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        lea     ecx, [rax+4]
        cmp     esi, ecx
        jle     .L8
        lea     rcx, [rdi+128+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        lea     ecx, [rax+5]
        cmp     esi, ecx
        jle     .L8
        lea     rcx, [rdi+160+rdx]
        add     eax, 6
        vmulss  xmm0, xmm1, DWORD PTR [rcx+12]
        vaddss  xmm0, xmm0, DWORD PTR [rcx]
        vmovss  DWORD PTR [rcx], xmm0
        cmp     esi, eax
        jle     .L8
        lea     rax, [rdi+192+rdx]
        vmulss  xmm0, xmm1, DWORD PTR [rax+12]
        vaddss  xmm0, xmm0, DWORD PTR [rax]
        vmovss  DWORD PTR [rax], xmm0
.L8:
        leave
        ret
.L10:
        ret
.L7:
        vzeroupper
        leave
        ret
.L5:
        xor     eax, eax
        jmp     .L3
.LC0:
        .long   1
        .long   3
        .long   5
        .long   7
        .long   5
        .long   7
        .long   1
        .long   3
.LC1:
        .long   5
        .long   7
        .long   1
        .long   3
        .long   1
        .long   3
        .long   5
        .long   7
.LC2:
        .long   0
        .long   2
        .long   4
        .long   6
        .long   4
        .long   6
        .long   0
        .long   2
.LC3:
        .long   4
        .long   6
        .long   0
        .long   2
        .long   0
        .long   2
        .long   4
        .long   6
