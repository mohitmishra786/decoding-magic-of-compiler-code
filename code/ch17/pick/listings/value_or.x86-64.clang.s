# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/pick.c
value_or:
        mov     eax, esi
        test    rdi, rdi
        je      .LBB2_2
        mov     eax, dword ptr [rdi]
.LBB2_2:
        ret
