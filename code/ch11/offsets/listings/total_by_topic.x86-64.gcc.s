# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/order.c
total_by_topic:
        test    esi, esi
        jle     .L4
        mov     esi, esi
        lea     rax, [rdi+8]
        pxor    xmm0, xmm0
        lea     rcx, [rsi+rsi*2]
        lea     rdx, [rax+rcx*8]
        and     ecx, 1
        je      .L3
        addsd   xmm0, QWORD PTR [rax]
        lea     rax, [rdi+32]
        cmp     rax, rdx
        je      .L12
.L3:
        addsd   xmm0, QWORD PTR [rax]
        add     rax, 48
        addsd   xmm0, QWORD PTR [rax-24]
        cmp     rax, rdx
        jne     .L3
        ret
.L4:
        pxor    xmm0, xmm0
        ret
.L12:
        ret
