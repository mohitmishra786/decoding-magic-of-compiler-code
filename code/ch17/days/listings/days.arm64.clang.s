// Clang 23.1.8, arm64
// clang -std=c17 -O2 -S c/days.c
days:
        sub     w8, w0, #2
        cmp     w8, #9
        b.hi    .LBB0_2
        adrp    x9, .Lswitch.table.days
        add     x9, x9, :lo12:.Lswitch.table.days
        ldrb    w0, [x9, w8, uxtw]
        ret
.LBB0_2:
        mov     w0, #31
        ret
