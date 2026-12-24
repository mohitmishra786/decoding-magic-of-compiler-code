# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/checked.c
checked_triple:
        imul    rax, rdi, 3
        mov     qword ptr [rsi], rax
        jno     .LBB1_2
        xor     eax, eax
        ret
.LBB1_2:
        inc     rax
        mov     qword ptr [rsi], rax
        setno   al
        ret
