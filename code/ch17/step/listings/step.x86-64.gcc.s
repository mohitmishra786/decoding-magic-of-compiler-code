# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/step.c
step:
        cmp     edi, 5
        ja      .L10
        mov     edi, edi
        jmp     [QWORD PTR .L4[0+rdi*8]]
.L4:
        .quad   .L9
        .quad   .L8
        .quad   .L7
        .quad   .L6
        .quad   .L5
        .quad   .L3
.L5:
        mov     eax, esi
        neg     eax
        ret
.L3:
        lea     eax, [0+rsi*4]
        ret
.L9:
        lea     eax, [rsi+1]
        ret
.L8:
        lea     eax, [rsi+rsi*2]
        ret
.L7:
        mov     eax, esi
        xor     eax, 85
        ret
.L6:
        movsxd  rax, esi
        mov     edx, esi
        imul    rax, rax, -1840700269
        sar     edx, 31
        shr     rax, 32
        add     eax, esi
        sar     eax, 2
        sub     eax, edx
        ret
step.cold:
.L10:
        mov     eax, esi
        ret
