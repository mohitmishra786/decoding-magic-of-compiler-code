# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/wait.c
wait_atomic:
.LBB2_1:
        mov     eax, dword ptr [rdi]
        test    eax, eax
        je      .LBB2_1
        ret
