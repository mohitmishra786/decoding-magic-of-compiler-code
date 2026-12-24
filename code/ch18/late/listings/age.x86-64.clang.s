# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/late.c
age:
        test    rdi, rdi
        je      .LBB0_1
        mov     eax, dword ptr [rdi + 4]
        ret
.LBB0_1:
        mov     eax, -1
        ret
