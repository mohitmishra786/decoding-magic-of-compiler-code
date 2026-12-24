# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/frame.c
step_and_keep:
        push    rbx
        mov     ebx, edi
        call    step
        add     eax, ebx
        pop     rbx
        ret
