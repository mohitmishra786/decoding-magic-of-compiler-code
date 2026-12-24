# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/particles.c
move_structs:
        test    esi, esi
        jle     .LBB0_5
        mov     eax, esi
        cmp     esi, 8
        ja      .LBB0_6
        xor     ecx, ecx
        jmp     .LBB0_3
.LBB0_6:
        mov     ecx, eax
        and     ecx, 7
        mov     edx, 8
        cmovne  rdx, rcx
        mov     rcx, rax
        sub     rcx, rdx
        vbroadcastss ymm1, xmm0
        mov     rdx, rcx
        mov     rsi, rdi
.LBB0_7:
        vmovups xmm2, xmmword ptr [rsi + 224]
        vmovups xmm3, xmmword ptr [rsi + 160]
        vmovups xmm4, xmmword ptr [rsi + 128]
        vunpcklps xmm5, xmm4, xmm3
        vinsertf128 ymm5, ymm0, xmm5, 1
        vmovups xmm6, xmmword ptr [rsi + 192]
        vmovlhps xmm7, xmm2, xmm6
        vshufps xmm7, xmm7, xmm7, 36
        vinsertf128 ymm7, ymm0, xmm7, 1
        vblendps ymm5, ymm5, ymm7, 192
        vmovups xmm7, xmmword ptr [rsi]
        vmovups xmm8, xmmword ptr [rsi + 32]
        vmovups xmm9, xmmword ptr [rsi + 64]
        vmovups xmm10, xmmword ptr [rsi + 96]
        vmovlhps xmm11, xmm10, xmm9
        vunpcklps xmm12, xmm7, xmm8
        vshufps xmm11, xmm12, xmm11, 36
        vblendps ymm5, ymm5, ymm11, 15
        vunpckhps xmm2, xmm6, xmm2
        vinsertf128 ymm2, ymm0, xmm2, 1
        vshufps xmm3, xmm3, xmm4, 51
        vshufps xmm3, xmm3, xmm3, 226
        vinsertf128 ymm3, ymm0, xmm3, 1
        vblendps ymm2, ymm3, ymm2, 192
        vunpckhps xmm3, xmm9, xmm10
        vshufps xmm4, xmm8, xmm7, 51
        vshufps xmm3, xmm4, xmm3, 226
        vblendps ymm2, ymm2, ymm3, 15
        vfmadd213ps ymm2, ymm1, ymm5
        vmovss  dword ptr [rsi], xmm2
        vextractps dword ptr [rsi + 32], xmm2, 1
        vextractps dword ptr [rsi + 64], xmm2, 2
        vextractps dword ptr [rsi + 96], xmm2, 3
        vextractf128 xmm2, ymm2, 1
        vmovss  dword ptr [rsi + 128], xmm2
        vextractps dword ptr [rsi + 160], xmm2, 1
        vextractps dword ptr [rsi + 192], xmm2, 2
        vextractps dword ptr [rsi + 224], xmm2, 3
        add     rsi, 256
        add     rdx, -8
        jne     .LBB0_7
.LBB0_3:
        sub     rax, rcx
        shl     rcx, 5
        add     rdi, rcx
.LBB0_4:
        vmovss  xmm1, dword ptr [rdi + 12]
        vfmadd213ss xmm1, xmm0, dword ptr [rdi]
        vmovss  dword ptr [rdi], xmm1
        add     rdi, 32
        dec     rax
        jne     .LBB0_4
.LBB0_5:
        vzeroupper
        ret
