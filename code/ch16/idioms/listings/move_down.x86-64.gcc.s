# GCC 16.2.0, x86-64
# gcc -std=c17 -O2 -S -masm=intel c/idioms.c
move_down:
        cmp     rsi, 1
        jbe     .L21
        lea     rdx, [-4+rsi*4]
        lea     rsi, [rdi+4]
        jmp     memmove
.L21:
        ret
