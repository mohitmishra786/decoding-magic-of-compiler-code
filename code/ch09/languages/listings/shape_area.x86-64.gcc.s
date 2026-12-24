# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/shape.c
shape_area:
        mov     rax, QWORD PTR [rdi]
        mov     rax, QWORD PTR [rax]
        cmp     rax, OFFSET FLAT:rect_area
        jne     .L9
        mov     eax, DWORD PTR [rdi+8]
        imul    eax, DWORD PTR [rdi+12]
        ret
.L9:
        jmp     rax
