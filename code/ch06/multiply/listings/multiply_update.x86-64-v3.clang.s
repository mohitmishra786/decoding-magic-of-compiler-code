# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/multiply.c
multiply_update:
        add     rsi, 28
        add     rdx, 14336
        xor     eax, eax
.LBB3_1:
        mov     rcx, rax
        shl     rcx, 11
        add     rcx, rdi
        mov     r8, rdx
        xor     r9d, r9d
.LBB3_2:
        vmovss  xmm0, dword ptr [rcx + 4*r9]
        mov     r10, r8
        xor     r11d, r11d
.LBB3_3:
        vmovss  xmm1, dword ptr [rsi + 4*r11 - 28]
        vmovss  xmm2, dword ptr [rsi + 4*r11 - 24]
        vfmadd231ss xmm0, xmm1, dword ptr [r10 - 14336]
        vfmadd231ss xmm0, xmm2, dword ptr [r10 - 12288]
        vmovss  xmm1, dword ptr [rsi + 4*r11 - 20]
        vfmadd132ss xmm1, xmm0, dword ptr [r10 - 10240]
        vmovss  xmm0, dword ptr [rsi + 4*r11 - 16]
        vfmadd132ss xmm0, xmm1, dword ptr [r10 - 8192]
        vmovss  xmm1, dword ptr [rsi + 4*r11 - 12]
        vfmadd132ss xmm1, xmm0, dword ptr [r10 - 6144]
        vmovss  xmm0, dword ptr [rsi + 4*r11 - 8]
        vfmadd132ss xmm0, xmm1, dword ptr [r10 - 4096]
        vmovss  xmm1, dword ptr [rsi + 4*r11 - 4]
        vfmadd132ss xmm1, xmm0, dword ptr [r10 - 2048]
        vmovss  xmm0, dword ptr [rsi + 4*r11]
        vfmadd132ss xmm0, xmm1, dword ptr [r10]
        add     r11, 8
        add     r10, 16384
        cmp     r11, 512
        jne     .LBB3_3
        vmovss  dword ptr [rcx + 4*r9], xmm0
        inc     r9
        add     r8, 4
        cmp     r9, 512
        jne     .LBB3_2
        inc     rax
        add     rsi, 2048
        cmp     rax, 512
        jne     .LBB3_1
        ret
