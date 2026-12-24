# Clang 23.1.8, x86-64
# clang -std=c17 -Os -S -masm=intel c/levels.c
add_to:
        test    edx, edx
        jle     .LBB0_3
        mov     eax, edx
        xor     ecx, ecx
.LBB0_2:
        mov     edx, dword ptr [rsi + 4*rcx]
        add     dword ptr [rdi + 4*rcx], edx
        inc     rcx
        cmp     rax, rcx
        jne     .LBB0_2
.LBB0_3:
        ret
