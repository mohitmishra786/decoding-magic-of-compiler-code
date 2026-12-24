# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/step.c
step_trusting:
        mov     edi, edi
        jmp     [QWORD PTR .L15[0+rdi*8]]
.L15:
        .quad   .L20
        .quad   .L19
        .quad   .L18
        .quad   .L17
        .quad   .L16
        .quad   .L14
.L14:
        lea     eax, [0+rsi*4]
        ret
.L16:
        mov     eax, esi
        neg     eax
        ret
.L20:
        lea     eax, [rsi+1]
        ret
.L19:
        lea     eax, [rsi+rsi*2]
        ret
.L18:
        mov     eax, esi
        xor     eax, 85
        ret
.L17:
        movsxd  rax, esi
        mov     edx, esi
        imul    rax, rax, -1840700269
        sar     edx, 31
        shr     rax, 32
        add     eax, esi
        sar     eax, 2
        sub     eax, edx
        ret
