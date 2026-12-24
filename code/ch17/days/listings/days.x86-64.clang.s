# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/days.c
days:
        add     edi, -2
        mov     eax, 31
        cmp     edi, 9
        ja      .LBB0_2
        mov     eax, edi
        lea     rcx, [rip + .Lswitch.table.days]
        movzx   eax, byte ptr [rax + rcx]
.LBB0_2:
        ret
