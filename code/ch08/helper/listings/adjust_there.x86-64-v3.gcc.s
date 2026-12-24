# GCC 16.2.0, x86-64-v3
# gcc -std=c17 -O3 -march=x86-64-v3 -S -masm=intel c/helper.c
adjust_there:
        test    esi, esi
        jle     .L17
        push    rbp
        mov     esi, esi
        push    rbx
        lea     rbp, [rdi+rsi*4]
        mov     rbx, rdi
        sub     rsp, 8
.L13:
        mov     edi, DWORD PTR [rbx]
        add     rbx, 4
        call    brighter_there
        mov     DWORD PTR [rbx-4], eax
        cmp     rbx, rbp
        jne     .L13
        add     rsp, 8
        pop     rbx
        pop     rbp
        ret
.L17:
        ret
