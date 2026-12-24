# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/distance.c
add_1_back:
        cmp     esi, 2
        jl      .LBB0_8
        mov     r8d, esi
        mov     eax, dword ptr [rdi]
        dec     r8
        mov     ecx, r8d
        and     ecx, 7
        add     esi, -2
        mov     edx, 1
        cmp     esi, 7
        jb      .LBB0_6
        and     r8, -8
        xor     edx, edx
.LBB0_3:
        add     eax, dword ptr [rdi + 4*rdx + 4]
        mov     dword ptr [rdi + 4*rdx + 4], eax
        add     eax, dword ptr [rdi + 4*rdx + 8]
        mov     dword ptr [rdi + 4*rdx + 8], eax
        add     eax, dword ptr [rdi + 4*rdx + 12]
        mov     dword ptr [rdi + 4*rdx + 12], eax
        add     eax, dword ptr [rdi + 4*rdx + 16]
        mov     dword ptr [rdi + 4*rdx + 16], eax
        add     eax, dword ptr [rdi + 4*rdx + 20]
        mov     dword ptr [rdi + 4*rdx + 20], eax
        add     eax, dword ptr [rdi + 4*rdx + 24]
        mov     dword ptr [rdi + 4*rdx + 24], eax
        add     eax, dword ptr [rdi + 4*rdx + 28]
        mov     dword ptr [rdi + 4*rdx + 28], eax
        add     eax, dword ptr [rdi + 4*rdx + 32]
        mov     dword ptr [rdi + 4*rdx + 32], eax
        add     rdx, 8
        cmp     r8, rdx
        jne     .LBB0_3
        test    rcx, rcx
        je      .LBB0_8
        inc     rdx
.LBB0_6:
        lea     rdx, [rdi + 4*rdx]
        xor     esi, esi
.LBB0_7:
        add     eax, dword ptr [rdx + 4*rsi]
        mov     dword ptr [rdx + 4*rsi], eax
        inc     rsi
        cmp     rcx, rsi
        jne     .LBB0_7
.LBB0_8:
        ret
