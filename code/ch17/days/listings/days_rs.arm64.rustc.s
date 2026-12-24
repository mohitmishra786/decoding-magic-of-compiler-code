// rustc 1.100.1, arm64
// rustc --crate-type=lib --emit=asm -O rust/days.rs
days_rs:
        sub     w8, w0, #2
        cmp     w8, #9
        b.hi    .LBB0_2
        adrp    x9, .Lswitch.table.days_rs
        add     x9, x9, :lo12:.Lswitch.table.days_rs
        ldrb    w0, [x9, w8, uxtw]
        ret
.LBB0_2:
        mov     w0, #31
        ret
