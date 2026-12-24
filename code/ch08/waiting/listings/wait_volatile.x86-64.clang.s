# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/wait.c
wait_volatile:
.LBB1_1:
        cmp     dword ptr [rdi], 0
        je      .LBB1_1
        ret
