# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/gather.c
follow:
        mov     eax, esi
        test    edx, edx
        jle     .LBB2_6
        mov     ecx, edx
        and     ecx, 7
        cmp     edx, 8
        jb      .LBB2_5
        and     edx, 2147483640
.LBB2_3:
        mov     eax, eax
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        mov     eax, dword ptr [rdi + 4*rax]
        add     edx, -8
        jne     .LBB2_3
        test    ecx, ecx
        je      .LBB2_6
.LBB2_5:
        mov     eax, eax
        mov     eax, dword ptr [rdi + 4*rax]
        dec     ecx
        jne     .LBB2_5
.LBB2_6:
        ret
