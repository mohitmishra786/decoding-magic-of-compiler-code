# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/order.c
total_by_size:
        test    esi, esi
        jle     .L16
        mov     esi, esi
        pxor    xmm0, xmm0
        sal     rsi, 4
        lea     rax, [rdi+rsi]
        and     esi, 16
        je      .L15
        addsd   xmm0, QWORD PTR [rdi]
        add     rdi, 16
        cmp     rdi, rax
        je      .L23
.L15:
        addsd   xmm0, QWORD PTR [rdi]
        add     rdi, 32
        addsd   xmm0, QWORD PTR [rdi-16]
        cmp     rdi, rax
        jne     .L15
        ret
.L16:
        pxor    xmm0, xmm0
        ret
.L23:
        ret
