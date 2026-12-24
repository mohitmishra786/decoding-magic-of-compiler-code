# Clang 23.1.8, x86-64-v3
# clang -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/helper.c
adjust_there:
        test    esi, esi
        jle     .LBB1_4
        push    r15
        push    r14
        push    rbx
        mov     rbx, rdi
        mov     r14d, esi
        xor     r15d, r15d
.LBB1_2:
        mov     edi, dword ptr [rbx + 4*r15]
        call    brighter_there@PLT
        mov     dword ptr [rbx + 4*r15], eax
        inc     r15
        cmp     r14, r15
        jne     .LBB1_2
        pop     rbx
        pop     r14
        pop     r15
.LBB1_4:
        ret
