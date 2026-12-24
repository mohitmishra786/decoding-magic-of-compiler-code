# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/work.c
sum_volatile:
        mov     dword ptr [rsp - 4], 0
        test    esi, esi
        jle     .LBB3_6
        mov     ecx, esi
        mov     eax, ecx
        and     eax, 3
        cmp     esi, 4
        jae     .LBB3_7
        xor     edx, edx
        jmp     .LBB3_4
.LBB3_7:
        and     ecx, 2147483644
        xor     edx, edx
.LBB3_8:
        mov     esi, dword ptr [rdi + 4*rdx]
        add     dword ptr [rsp - 4], esi
        mov     esi, dword ptr [rdi + 4*rdx + 4]
        add     dword ptr [rsp - 4], esi
        mov     esi, dword ptr [rdi + 4*rdx + 8]
        add     dword ptr [rsp - 4], esi
        mov     esi, dword ptr [rdi + 4*rdx + 12]
        add     dword ptr [rsp - 4], esi
        add     rdx, 4
        cmp     rcx, rdx
        jne     .LBB3_8
        test    rax, rax
        je      .LBB3_6
.LBB3_4:
        lea     rcx, [rdi + 4*rdx]
        xor     edx, edx
.LBB3_5:
        mov     esi, dword ptr [rcx + 4*rdx]
        add     dword ptr [rsp - 4], esi
        inc     rdx
        cmp     rax, rdx
        jne     .LBB3_5
.LBB3_6:
        ret
