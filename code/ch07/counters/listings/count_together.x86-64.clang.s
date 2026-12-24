# Clang 23.1.8, x86-64
# clang -std=c17 -O2 -S -masm=intel c/counters.c
count_together:
        test    rsi, rsi
        jle     .LBB0_6
        mov     eax, esi
        and     eax, 7
        cmp     rsi, 8
        jb      .LBB0_5
        movabs  rcx, 9223372036854775800
        and     rsi, rcx
.LBB0_3:
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        lock    inc	qword ptr [rdi]
        add     rsi, -8
        jne     .LBB0_3
        test    rax, rax
        je      .LBB0_6
.LBB0_5:
        lock    inc	qword ptr [rdi]
        dec     rax
        jne     .LBB0_5
.LBB0_6:
        ret
