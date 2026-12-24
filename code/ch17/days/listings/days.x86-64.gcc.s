# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/days.c
days:
        cmp     edi, 11
        ja      .L3
        mov     eax, 1
        mov     ecx, edi
        sal     rax, cl
        test    eax, 2640
        mov     eax, 30
        jne     .L1
        xor     eax, eax
        cmp     edi, 2
        setne   al
        lea     eax, [rax+28+rax*2]
        ret
.L3:
        mov     eax, 31
.L1:
        ret
