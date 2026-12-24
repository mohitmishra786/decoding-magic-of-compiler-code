# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/unroll.c
translate_8:
        movzx   eax, byte ptr [rsi]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi], al
        movzx   eax, byte ptr [rsi + 1]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 1], al
        movzx   eax, byte ptr [rsi + 2]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 2], al
        movzx   eax, byte ptr [rsi + 3]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 3], al
        movzx   eax, byte ptr [rsi + 4]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 4], al
        movzx   eax, byte ptr [rsi + 5]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 5], al
        movzx   eax, byte ptr [rsi + 6]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 6], al
        movzx   eax, byte ptr [rsi + 7]
        movzx   eax, byte ptr [rdx + rax]
        mov     byte ptr [rdi + 7], al
        ret
