# Clang 23.1.8, x86-64
# clang -std=c17 -O0 -S -masm=intel c/sum.c
sum_to:
        push    rbp
        mov     rbp, rsp
        mov     dword ptr [rbp - 4], edi
        mov     dword ptr [rbp - 8], 0
        mov     dword ptr [rbp - 12], 1
.LBB0_1:
        mov     eax, dword ptr [rbp - 12]
        cmp     eax, dword ptr [rbp - 4]
        jg      .LBB0_4
        mov     eax, dword ptr [rbp - 12]
        add     eax, dword ptr [rbp - 8]
        mov     dword ptr [rbp - 8], eax
        mov     eax, dword ptr [rbp - 12]
        add     eax, 1
        mov     dword ptr [rbp - 12], eax
        jmp     .LBB0_1
.LBB0_4:
        mov     eax, dword ptr [rbp - 8]
        pop     rbp
        ret
