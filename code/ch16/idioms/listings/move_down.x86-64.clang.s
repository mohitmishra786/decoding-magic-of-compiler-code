# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/idioms.c
move_down:
        cmp     rsi, 2
        jb      .LBB4_1
        lea     rax, [rdi + 4]
        lea     rdx, [4*rsi - 4]
        mov     rsi, rax
        jmp     memmove@PLT
.LBB4_1:
        ret
